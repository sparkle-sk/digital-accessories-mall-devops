const localtunnel = require('localtunnel');
(async () => {
  try {
    const tunnel = await localtunnel({ port: 8082 });
    console.log('TUNNEL_URL=' + tunnel.url);
    tunnel.on('close', () => console.log('tunnel closed'));
  } catch (e) {
    console.error('ERROR:', e.message);
  }
})();
