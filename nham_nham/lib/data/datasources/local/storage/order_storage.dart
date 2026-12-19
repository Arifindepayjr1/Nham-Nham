// Picks the right storage for the platform: a file in the app's documents
// directory on mobile/desktop, the browser's localStorage on the web.
export 'order_storage_io.dart'
    if (dart.library.js_interop) 'order_storage_web.dart';
