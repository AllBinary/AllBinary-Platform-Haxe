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
package org.allbinary.business.user.commerce.inventory.order;

import jre.io.Serializable;
import jre.util.HashMap;
import jre.util.Set;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.business.entry.EntryData;
import org.allbinary.business.user.commerce.inventory.basket.BasketInterface;
import org.allbinary.business.user.commerce.money.payment.PaymentData;
import org.allbinary.business.user.commerce.shipping.ShippingMethodData;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class Order implements OrderInterface implements Serializable {
    private var basket : BasketInterface;
    private var paymentMethod : String;
    private var shippingType : String;
    private var storeName : String;
    private var special : String;
    private var id : String;
    private var userComment : String = null;
    private var userCancelComment : String = null;
    private var storeComment : String = null;
    private var storeCancelComment : String = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(Order);
        if (args.length == 1) {
            final basket : BasketInterface = args[0];
            this._newOrder0(basket);
        }
        else if (args.length == 6) {
            final storeName : String = args[0];
            final basket : BasketInterface = args[1];
            final id : String = args[2];
            final shippingType : String = args[3];
            final special : String = args[4];
            final paymentMethod : String = args[5];
            this._newOrder1(storeName, basket, id, shippingType, special, paymentMethod);
        }
    }

    private function _newOrder0(basket : BasketInterface) : Void {
        this.basket = basket;
        this.id = null;
        this.shippingType = StringUtil.getInstance().EMPTY_STRING;
    }

    private function _newOrder1(storeName : String, basket : BasketInterface, id : String, shippingType : String, special : String, paymentMethod : String) : Void {
        this.storeName = storeName;
        this.basket = basket;
        this.id = id;
        this.shippingType = shippingType;
        this.special = special;
        this.paymentMethod = paymentMethod;
    }

    public function isIdValid() : Null<Bool> {
        if (this.getId() == null || jre.lang.JavaObject.compareTo(this.getId(), StringUtil.getInstance().EMPTY_STRING) == 0 || jre.lang.JavaString.length(this.getId()) > OrderHistoryData.MAXIDLEN || !StringValidationUtil.getInstance().isNumber(this.getId())) {
            return false;
        }
        return true;
    }

    public function isValid() : Null<Bool> {
        return true;
    }

    public function getIdValidationInfo() : String {
        final EMPTY_STRING : String = StringUtil.getInstance().EMPTY_STRING;
        if (this.getId() == null || jre.lang.JavaObject.compareTo(this.getId(), EMPTY_STRING) == 0 || jre.lang.JavaString.length(this.getId()) > OrderHistoryData.MAXIDLEN || !StringValidationUtil.getInstance().isNumber(this.getId())) {
            return "Please enter a valid order Id < " + jre.lang.JavaField.text(OrderHistoryData.MAXIDLEN) + " digits in length.<br>";
        }
        return EMPTY_STRING;
    }

    public function setShippingMethod(shippingType : String) : Void {
        this.shippingType = shippingType;
    }

    public function setPaymentMethod(value : String) : Void {
        this.paymentMethod = value;
    }

    public function setSpecial(special : String) : Void {
        this.special = special;
    }

    public function setId(value : String) : Void {
        this.id = value;
    }

    public function setStoreName(value : String) : Void {
        this.storeName = value;
    }

    public function setUserComments(value : String) : Void {
        this.userComment = value;
    }

    public function setUserCancelComments(value : String) : Void {
        this.userCancelComment = value;
    }

    public function setStoreComments(value : String) : Void {
        this.storeComment = value;
    }

    public function setStoreCancelComments(value : String) : Void {
        this.storeCancelComment = value;
    }

    public function getBasket() : BasketInterface {
        return this.basket;
    }

    public function getShippingMethod() : String {
        return this.shippingType;
    }

    public function getPaymentMethod() : String {
        return this.paymentMethod;
    }

    public function getSpecial() : String {
        return this.special;
    }

    public function getId() : String {
        return this.id;
    }

    public function getStoreName() : String {
        return this.storeName;
    }

    public function getUserComments() : String {
        return this.userComment;
    }

    public function getUserCancelComments() : String {
        return this.userCancelComment;
    }

    public function getStoreComments() : String {
        return this.storeComment;
    }

    public function getStoreCancelComments() : String {
        return this.storeCancelComment;
    }

    public function reviewOrder(paymentMethod : String) : String {
        return "Create your own Order.reviewOrder";
    }

    public function viewOrder(paymentMethod : String) : String {
        return "Create your own Order.viewOrder";
    }

    public function emailOrder(userName : String, paymentMethod : String, storeFrontInterface : StoreFrontInterface) : String {
        return "Create your own Order.emailOrder";
    }

    public function toHashMapOrder() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(PaymentData.METHOD, this.paymentMethod);
        hashMap.put(ShippingMethodData.NAME, this.shippingType);
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
        hashMap.put(EntryData.getInstance().SPECIAL, this.special);
        hashMap.put(OrderData.ID, this.id);
        hashMap.put(OrderData.CUSTOMERCOMMENT, this.userComment);
        hashMap.put(OrderData.CUSTOMERCANCELCOMMENT, this.userCancelComment);
        hashMap.put(OrderData.STORECOMMENT, this.storeComment);
        hashMap.put(OrderData.STORECANCELCOMMENT, this.storeCancelComment);
        return hashMap;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var hashMap : HashMap<Dynamic, Dynamic> = this.toHashMapOrder();
        var keySet : Set<Dynamic> = hashMap.keySet();
        var keyArray : haxe.ds.Vector<Any> = keySet.toArray();
        var size : Int = keyArray.length;
        var node : Node = document.createElement(OrderData.ORDER);
        for (i in 0...size) {
            var name : String = (cast keyArray[i] : String);
            var value : String = (cast hashMap.get(name) : String);
            value = StringUtil.getInstance().getNonNull(value);
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        return node;
    }

}

