# Official Memos image, pinned by tag and digest. To upgrade, change both.
FROM docker.io/neosmemo/memos:26.11.3@sha256:5466b9cc0b652b7f93bba3a3e5f4d77fd8552420c6e98ea07508a04d4bcef86a

# The image's entrypoint drops to uid 10001, which can't write to the Bottle
# data dir. Under rootless podman, container root is the unprivileged host
# user, so stay root. The entrypoint supports MEMOS_UID=0 for this case.
ENV MEMOS_UID=0 \
    MEMOS_GID=0 \
    MEMOS_PORT=5230

# Keep the database and attachments in the Bottle app data dir.
ENTRYPOINT ["/usr/local/memos/entrypoint.sh", "sh", "-c", "exec /usr/local/memos/memos --data \"$BOTTLE_APP_DATA_DIR\""]
