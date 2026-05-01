load("//:copybara.bzl", "copybara_config")

config = tag_class(attrs = {"version": attr.string(), "sha256": attr.string()})

def _copybara_config_impl(module_ctx):
    for mod in module_ctx.modules:
        for config_tag in mod.tags.config:
            copybara_config(
                copybara_sha256 = config_tag.sha256,
                copybara_version = config_tag.version,
            )

copybara_config_extension = module_extension(
    implementation = _copybara_config_impl,
    tag_classes = {"config": config},
)
