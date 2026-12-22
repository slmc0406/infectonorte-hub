-- Las copias cifradas se guardan como application/octet-stream y el bucket no admitía ese tipo.
-- No cambia los demás tipos permitidos, el límite de tamaño ni la privacidad del bucket.
update storage.buckets
set allowed_mime_types = array_append(allowed_mime_types, 'application/octet-stream')
where id = 'hub-documents' and allowed_mime_types is not null
  and not ('application/octet-stream' = any(allowed_mime_types));
