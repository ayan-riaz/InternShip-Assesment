import 'package:flutter/material.dart';
import 'package:internship_asessment/models/ads_model.dart';
import 'package:internship_asessment/models/item_category_model.dart';
import 'package:internship_asessment/models/item_model.dart';

var ads = [
  AdsModel(image: Image.asset('assets/ad2.jpg')),
  AdsModel(image: Image.asset('assets/ad2.jpg')),
  AdsModel(image: Image.asset('assets/ad2.jpg')),
];

List<ItemCategoryModel> dummyCategories = [
  ItemCategoryModel(title: "All", category: Categories.all),
  ItemCategoryModel(title: "Grocery", category: Categories.grocery),
  ItemCategoryModel(title: "Beauty", category: Categories.beauty),
  ItemCategoryModel(title: "Beauty", category: Categories.beauty),
  ItemCategoryModel(title: "Beauty", category: Categories.beauty),
  ItemCategoryModel(title: "Beauty", category: Categories.beauty),
];

List<SubCategory> grocerySubcategories = [
  SubCategory.breakfast,
  SubCategory.freshMilk,
  SubCategory.cereal,
  SubCategory.breads,
  SubCategory.meat,
  SubCategory.fruits,
  SubCategory.vegetables,
];

List<SubCategory> beautySubcategories = [
  SubCategory.beautyMakeup,
  SubCategory.beautySkin,
];

/// Dummy Items
List<ItemModel> dummyItems = [
  ItemModel(
    id: "1",
    title: "Fresh Milk Pack",
    description: "Dairy milk pack 1L",
    imageUrl: "https://i.imgur.com/Q7ZVQ4v.jpeg",
    price: 180,
    category: Categories.grocery,
    subCategory: SubCategory.freshMilk,
  ),
  ItemModel(
    id: "2",
    title: "Brown Bread",
    description: "Whole wheat bread",
    imageUrl: "https://i.imgur.com/XZ3Fq3V.jpeg",
    price: 140,
    category: Categories.grocery,
    subCategory: SubCategory.breads,
  ),
  ItemModel(
    id: "3",
    title: "Beef Meat",
    description: "Fresh beef 1kg",
    imageUrl: "https://i.imgur.com/7QFcxgJ.jpeg",
    price: 900,
    category: Categories.grocery,
    subCategory: SubCategory.meat,
  ),
  ItemModel(
    id: "4",
    title: "Lipstick Red",
    description: "Long-lasting beauty lipstick",
    imageUrl: "https://i.imgur.com/fkNw2Bw.jpeg",
    price: 650,
    category: Categories.beauty,
    subCategory: SubCategory.beautyMakeup,
  ),
  ItemModel(
    id: "5",
    title: "Face Wash",
    description: "Oil control face wash",
    imageUrl: "https://i.imgur.com/t9Z5pNW.jpeg",
    price: 350,
    category: Categories.beauty,
    subCategory: SubCategory.beautySkin,
  ),
];
