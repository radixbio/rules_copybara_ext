load("@rules_java//java:defs.bzl", "java_binary")

exports_files([
    "pr.bara.sky.tmpl",
    "push.bara.sky.tmpl",
    "copybara.bzl",
    "copybara_dependencies.bzl",
])

java_binary(
    name = "copybara",
    main_class = "com.google.copybara.Main",
    visibility = ["//visibility:public"],
    runtime_deps = ["@com_github_google_copybara//jar"],
)
