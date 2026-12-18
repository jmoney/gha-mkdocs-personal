import mkdocs.plugins


# A site with a single page gets no left navigation sidebar: it would hold one link.
@mkdocs.plugins.event_priority(-50)
def on_page_markdown(markdown, page, config, files, **kwargs):
    pages = [f for f in files.documentation_pages() if not f.src_uri.startswith("license")]
    if len(pages) <= 1:
        hide = page.meta.setdefault("hide", [])
        if "navigation" not in hide:
            hide.append("navigation")
    return markdown
