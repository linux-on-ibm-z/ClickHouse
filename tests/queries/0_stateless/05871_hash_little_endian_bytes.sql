-- The hash of a DateTime64 / Time64 / Time / BFloat16 / Interval value is the hash of its little-endian bytes on every platform.

SELECT cityHash64(toDateTime64(5, 3, 'UTC')) = cityHash64(unhex('8813000000000000'));
SELECT sipHash64(toDateTime64(5, 3, 'UTC')) = sipHash64(unhex('8813000000000000'));
SELECT cityHash64(toTime64(5, 3)) = cityHash64(unhex('8813000000000000'));
SELECT cityHash64(toTime(5)) = cityHash64(unhex('05000000'));
SELECT cityHash64(toBFloat16(1.5)) = cityHash64(unhex('c03f'));
SELECT cityHash64(toIntervalSecond(5)) = cityHash64(unhex('0500000000000000'));
SELECT sipHash64(toIntervalSecond(5)) = sipHash64(unhex('0500000000000000'));

-- DateTime64 hashes like a Decimal64 with the same underlying Int64
SELECT cityHash64(toDateTime64(5, 3, 'UTC')) = cityHash64(toDecimal64(5, 3));

-- An Interval hashes like a Decimal64 with the same underlying Int64, for every kind
SELECT cityHash64(toIntervalDay(5)) = cityHash64(toDecimal64(5, 0));

-- Non-constant columns, several arguments, nested types
SELECT sum(cityHash64(toDateTime64(number, 3, 'UTC')) = cityHash64(CAST(toDateTime64(number, 3, 'UTC') AS Decimal64(3)))) = count() FROM numbers(1000);
SELECT sum(cityHash64(number, toDateTime64(number, 3, 'UTC')) = cityHash64(number, CAST(toDateTime64(number, 3, 'UTC') AS Decimal64(3)))) = count() FROM numbers(1000);
SELECT sum(cityHash64(toTime(number)) = cityHash64(toInt32(number)::Decimal32(0))) = count() FROM numbers(1000);
SELECT sum(cityHash64(toBFloat16(number)) = cityHash64(unhex(['0000', '803f', '0040', '4040', '8040'][number + 1]))) = count() FROM numbers(5);
SELECT sum(cityHash64(toIntervalSecond(number)) = cityHash64(toInt64(number)::Decimal64(0))) = count() FROM numbers(1000);
SELECT cityHash64([toDateTime64(5, 3, 'UTC')]) = cityHash64([toDecimal64(5, 3)]);
SELECT cityHash64(toNullable(toDateTime64(5, 3, 'UTC'))) = cityHash64(toDecimal64(5, 3));
