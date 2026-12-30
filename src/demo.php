<?php
declare(strict_types=1);
require_once __DIR__ .'/classes/category.php';

$object_1 = new Category(1, 'IT');
$object_2 = new Category(2, 'design', 'kkkk');
echo $object_2->getId(1) . '<br>';
echo $object_1->getId(2) . '<br>';
echo $object_2->getDescription() . '<br>';
echo $object_1->getDescription('hhh') . '<br>';
echo $object_1->getName('assia') . '<br>';
echo $object_2->getName('imane') . '<br>';
// echo $object_1->description;
?>