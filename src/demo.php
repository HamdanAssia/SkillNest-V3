<?php
declare(strict_types=1);
require_once __DIR__ .'/classes/category.php';

$object_1 = new Category(1, 'IT', 'hhhh');
$object_2 = new Category(2, 'design', 'kkkk');
echo $object_2->name . '<br>';
echo $object_1->name . '<br>';
// echo $object_1->description;
?>