var fib = function (n) {
  if (n === 0) return 0;
  if (n === 1) return 1;
  return fib(n - 1) + fib(n - 2);
};
var cases = [[0,0],[1,1],[2,1],[3,2],[4,3],[5,5],[10,55]];
var ok = true;
cases.forEach(function (c) {
  var got = fib(c[0]);
  console.log('fib(' + c[0] + ') = ' + got + (got === c[1] ? '  ok' : '  FAIL'));
  if (got !== c[1]) ok = false;
});
process.exit(ok ? 0 : 1);