-- Keep original version IDs and numbers for signed contracts and old clients.
ALTER TABLE document_versions ADD COLUMN attachment_id TEXT;
ALTER TABLE document_versions ADD COLUMN attachment_version INTEGER CHECK(attachment_version > 0);
UPDATE document_versions SET attachment_id = document_id, attachment_version = version;
CREATE UNIQUE INDEX idx_document_attachment_version
  ON document_versions(document_id, attachment_id, attachment_version);
