importScripts(
  'https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js'
);

importScripts(
  'https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js'
);

firebase.initializeApp({
  apiKey: 'AIzaSyAG9AAX3HDWDgQJRJ7DEm0opLuc8hAupds',
  authDomain: 'mobile-app-3ecc6.firebaseapp.com',
  databaseURL: 'https://mobile-app-3ecc6-default-rtdb.firebaseio.com',
  projectId: 'mobile-app-3ecc6',
  storageBucket: 'mobile-app-3ecc6.firebasestorage.app',
  messagingSenderId: '714262656790',
  appId: '1:714262656790:web:b44d39104ba5e582858237'
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log('Получено уведомление', payload);
});
