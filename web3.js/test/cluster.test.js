// @flow
import {clusterApiUrl} from '../src/util/cluster';

test('invalid', () => {
  expect(() => {
    // $FlowExpectedError
    clusterApiUrl('abc123');
  }).toThrow();
});

test('devnet', () => {
  expect(clusterApiUrl()).toEqual('https://devnet.trezoa.com');
  expect(clusterApiUrl('devnet')).toEqual('https://devnet.trezoa.com');
  expect(clusterApiUrl('devnet', true)).toEqual('https://devnet.trezoa.com');
  expect(clusterApiUrl('devnet', false)).toEqual('http://devnet.trezoa.com');
});
