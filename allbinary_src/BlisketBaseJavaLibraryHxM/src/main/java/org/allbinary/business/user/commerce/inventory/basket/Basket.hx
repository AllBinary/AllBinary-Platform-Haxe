/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.business.user.commerce.inventory.basket;

import jre.io.Serializable;
import jre.util.HashMap;
import jre.util.Set;
import org.allbinary.business.user.commerce.inventory.item.ItemInterface;
import org.allbinary.business.user.commerce.money.Money;
import org.allbinary.business.user.commerce.money.MoneyException;
import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity;
import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory;
import org.allbinary.logic.StdUtil;

class Basket implements BasketInterface implements Serializable {
    private var items : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
    public function new() {
    }

    public function addItem(id : String, num : String) : Void {
        if (this.items.containsKey(id)) {
            var oldNumStr : String = (cast this.items.get(id) : String);
            var oldNumInt : Null<Int> = jre.lang.Integer.valueOf(oldNumStr);
            var numInt : Null<Int> = jre.lang.Integer.valueOf(num);
            var newNumInt : Null<Int> = jre.lang.JavaNumber.toInt(oldNumInt) + jre.lang.JavaNumber.toInt(numInt);
            this.items.put(id, Std.string(newNumInt));
        } else {
            this.items.put(id, num);
        }
    }

    public function removeItem(id : String) : Void {
        this.items.remove(id);
    }

    public function adjustItem(id : String, num : String) : Void {
        if (jre.lang.JavaObject.intValue(jre.lang.Integer.valueOf(num)) > 0) {
            this.items.put(id, num);
        } else {
            this.items.remove(id);
        }
    }

    public function getTotalWeight() : String {
        final itemsAndNumberInBasket : HashMap<Dynamic, Dynamic> = this.getItems();
        final totalWeight : Money = new Money();
        if (itemsAndNumberInBasket.size() > 0) {
            final items : Set<Dynamic> = itemsAndNumberInBasket.keySet();
            var product : String = null;
            var weightFloat : Null<Float> = null;
            final itemArray : haxe.ds.Vector<Any> = items.toArray();
            final size : Int = itemArray.length;
            for (index in 0...size) {
                product = (cast itemArray[index] : String);
                weightFloat = new InventoryEntity().getWeight(product);
                weightFloat = jre.lang.JavaObject.floatValue(getNumberOf(product)) * jre.lang.JavaNumber.toFloat(weightFloat);
                totalWeight.add(Std.string(weightFloat));
            }
        }
        return Std.string(totalWeight);
    }

    public function getNumberOfItems() : Null<Int> {
        return this.items.size();
    }

    public function getIds() : Set<Dynamic> {
        var set : Set<Dynamic> = this.items.keySet();
        return set;
    }

    public function getItems() : HashMap<Dynamic, Dynamic> {
        return this.items;
    }

    public function getNumberOf(product : String) : Null<Int> {
        var numStr : String = (cast this.items.get(product) : String);
        return jre.lang.Integer.valueOf(numStr);
    }

    // throws MoneyException
    public function getSubTotal() : Money {
        var itemsAndNumberInBasket : HashMap<Dynamic, Dynamic> = this.getItems();
        var subTotal : Money = new Money();
        if (itemsAndNumberInBasket.size() > 0) {
            var items : Set<Dynamic> = itemsAndNumberInBasket.keySet();
            var inventoryEntityFactory : InventoryEntityFactory = InventoryEntityFactory.getInstance();
            var inventoryEntity : InventoryEntity = (cast inventoryEntityFactory.getInventoryEntityInstance() : InventoryEntity);
            final itemArray : haxe.ds.Vector<Any> = items.toArray();
            final size : Int = itemArray.length;
            for (index in 0...size) {
                var product : String = (cast itemArray[index] : String);
                var itemInterface : ItemInterface = inventoryEntity.getItem(product);
                var productTotal : Money = itemInterface.getPrice();
                productTotal.multiply(jre.lang.JavaObject.intValue(getNumberOf(product)));
                subTotal.add(Std.string(productTotal));
            }
        }
        return subTotal;
    }

}

