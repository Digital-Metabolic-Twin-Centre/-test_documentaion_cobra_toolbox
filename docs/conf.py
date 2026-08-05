from datetime import datetime

project = "Test Documentaion Cobra Toolbox"
author = "Digital Metabolic Twin Centre"
copyright = f"{datetime.now().year}, {author}"

extensions = [
    "sphinx.ext.autodoc",
    "sphinx.ext.napoleon",
    "autoapi.extension",
]

templates_path = ["_templates"]
exclude_patterns = ["_build", "Thumbs.db", ".DS_Store"]

html_theme = "sphinx_rtd_theme"
html_static_path = ["_static"]
html_css_files = ["custom-wide.css"]
html_favicon = "_static/img/favicon.ico"

def setup(app):
    """Setup Sphinx to handle AutoAPI import errors gracefully."""
    try:
        from autoapi import _astroid_utils
        original_get_full_import_name = _astroid_utils.get_full_import_name

        def safe_get_full_import_name(module_node, level):
            """Safely get full import name, handling TooManyLevelsError."""
            try:
                return original_get_full_import_name(module_node, level)
            except Exception as e:
                if 'TooManyLevels' in type(e).__name__:
                    partial_name = None
                    if isinstance(level, str):
                        partial_name = level
                    elif hasattr(module_node, "names"):
                        for import_name, imported_as in module_node.names:
                            partial_name = imported_as or import_name
                            if partial_name:
                                break
                    module_name = getattr(module_node, "modname", "") or ""
                    if module_name and partial_name:
                        return f"{module_name}.{partial_name}"
                    return partial_name or module_name or "__autoapi_unresolved__"
                raise

        _astroid_utils.get_full_import_name = safe_get_full_import_name
    except (ImportError, AttributeError):
        pass


autoapi_type = "python"
autoapi_dirs = ["../autoapi_include"]
autoapi_keep_files = False
autoapi_generate_api_docs = True
autoapi_add_toctree_entry = False
