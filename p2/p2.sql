SELECT *
FROM order_details od
WHERE EXISTS (
	SELECT shipper_id
	FROM orders
	WHERE id = od.order_id AND shipper_id = 3
);