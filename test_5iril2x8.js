const { expect } = require('chai');
const { add, isEven } = require('./mathUtils');

describe('Math Utility Functions', function() {
    describe('add()', function() {
        it('should return the sum of two numbers', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should handle negative numbers', function() {
            const result = add(-2, 5);
            expect(result).to.equal(3);
        });

        it('should handle decimal numbers', function() {
            const result = add(2.5, 3.7);
            expect(result).to.equal(6.2);
        });

        it('should return 0 when adding 0 to a number', function() {
            const result = add(10, 0);
            expect(result).to.equal(10);
        });
    });

    describe('isEven()', function() {
        it('should return true for even numbers', function() {
            expect(isEven(4)).to.be.true;
            expect(isEven(0)).to.be.true;
            expect(isEven(-2)).to.be.true;
        });

        it('should return false for odd numbers', function() {
            expect(isEven(3)).to.be.false;
            expect(isEven(-1)).to.be.false;
            expect(isEven(7)).to.be.false;
        });

        it('should work with decimal numbers (will be false)', function() {
            expect(isEven(4.5)).to.be.false;
        });
    });
});