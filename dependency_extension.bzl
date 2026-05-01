load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_jar")
load("@com_github_rules_copybara_config//:config.bzl", "COPYBARA_SHA256", "COPYBARA_VERSION")

def _copybara_dependency_impl(module_ctx):
    http_jar(
        name = "com_github_google_copybara",
        sha256 = COPYBARA_SHA256,
        urls = ["https://github.com/google/copybara/releases/download/" + COPYBARA_VERSION + "/copybara_deploy.jar"],
    )

copybara_dependency_extension = module_extension(
    implementation = _copybara_dependency_impl,
)
