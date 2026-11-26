const session = require('./utils/session');
App({globalData:{selection:[],bookingStore:null,lookups:null},onLaunch(){session.restore();}});
