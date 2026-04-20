const crypto = require('crypto');
function hash(p) { return crypto.createHash('sha256').update(p).digest('hex'); }
console.log('abc:', hash('abc').substring(0, 5));
console.log('123456:', hash('123456').substring(0, 5));
console.log('password:', hash('password').substring(0, 5));
console.log('piyush:', hash('piyush').substring(0, 5));
