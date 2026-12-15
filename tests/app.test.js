const getMessage = require('../src/app');

test('CartForge application should return welcome message', () => {
    expect(getMessage()).toBe('Welcome to CartForge Application!');
});
