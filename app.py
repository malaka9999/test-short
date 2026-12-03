"""MY AI SHORTS STUDIO v2.0 — Futuristic White UI Entry Point."""

from __future__ import annotations

import streamlit as st

from config.settings import APP_NAME, APP_VERSION
from core.template_manager import ensure_default_template_exists
from core.youtube_uploader import connect_youtube_channel, get_connection_status, YouTubeUploadError
from database.database import DatabaseManager
from ui.create_shorts_page import render_create_shorts_page
from ui.home_page import render_home_page
from ui.projects_page import render_projects_page
from ui.settings_page import render_settings_page
from ui.styles import inject_custom_css
from ui.templates_page import render_templates_page
from ui.youtube_page import render_youtube_page

st.set_page_config(
    page_title=APP_NAME,
    page_icon="🎬",
    layout="wide",
    initial_sidebar_state="expanded",
)

PAGES = [
    "Home",
    "Create Shorts",
    "My Projects",
    "Templates",
    "YouTube Schedule",
    "Settings",
]


def main() -> None:
    inject_custom_css()
    db = DatabaseManager()
    ensure_default_template_exists(db)

    if "nav_page" not in st.session_state or st.session_state["nav_page"] not in PAGES:
        st.session_state["nav_page"] = "Home"

    with st.sidebar:
        st.markdown(f"### {APP_NAME}")
        st.caption(f"v{APP_VERSION}")
        st.markdown("---")

        current_page = st.session_state["nav_page"]
        idx = PAGES.index(current_page)
        selected = st.radio("Navigation", options=PAGES, index=idx, label_visibility="collapsed")
        if selected != current_page:
            st.session_state["nav_page"] = selected
            st.rerun()

        st.markdown("---")
        default_tpl = db.get_default_template()
        if default_tpl:
            st.caption(f"Default Template: **{default_tpl.name}**")

        st.markdown("---")
        st.caption("YouTube Channel")
        yt_status = get_connection_status()
        if yt_status["connected"]:
            st.success(f"Connected: {yt_status['channel_name']}")
        else:
            st.caption("Not connected")
            if st.button("Connect YouTube Channel", use_container_width=True):
                if yt_status["has_secrets"]:
                    try:
                        connect_youtube_channel()
                        st.rerun()
                    except YouTubeUploadError as exc:
                        st.error(str(exc))
                else:
                    st.session_state["nav_page"] = "YouTube Schedule"
                    st.rerun()

    page = st.session_state["nav_page"]
    if page == "Home":
        render_home_page(db)
    elif page == "Create Shorts":
        render_create_shorts_page(db)
    elif page == "My Projects":
        render_projects_page(db)
    elif page == "Templates":
        render_templates_page(db)
    elif page == "YouTube Schedule":
        render_youtube_page(db)
    elif page == "Settings":
        render_settings_page(db)


if __name__ == "__main__":
    main()
