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
package org.allbinary.business.user.address;

import jre.util.HashMap;
import jre.util.Set;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StreetAddress {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var id : String;
    private var name : String;
    private var street : String;
    private var city : String;
    private var state : String;
    private var code : String;
    private var country : String;
    private var isDefaultField : Bool = false;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(StreetAddress);
        if (args.length == 0) {
            this._newStreetAddress0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newStreetAddress1(node);
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "StreetAddress" : (args[0] == null || Std.isOfType(args[0], StreetAddress)))) {
            final streetAddress : StreetAddress = args[0];
            this._newStreetAddress2(streetAddress);
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "HttpServletRequest" : (args[0] == null || Std.isOfType(args[0], HttpServletRequest)))) {
            final request : HttpServletRequest = args[0];
            this._newStreetAddress3(request);
        }
        else if (args.length == 6) {
            final name : String = args[0];
            final street : String = args[1];
            final city : String = args[2];
            final state : String = args[3];
            final code : String = args[4];
            final country : String = args[5];
            this._newStreetAddress4(name, street, city, state, code, country);
        }
        else if (args.length == 1) {
            final address : HashMap<Dynamic, Dynamic> = args[0];
            this._newStreetAddress5(address);
        }
    }

    private function _newStreetAddress0() : Void {
    }

    private function _newStreetAddress1(node : Node) : Void {
        final nameNode : Node = DomSearchHelper.getNode(StreetAddressData.NAME, node.getChildNodes());
        this.name = DomNodeHelper.getTextNodeValue(nameNode);
        final streetNode : Node = DomSearchHelper.getNode(StreetAddressData.STREET, node.getChildNodes());
        this.street = DomNodeHelper.getTextNodeValue(streetNode);
        final cityNode : Node = DomSearchHelper.getNode(StreetAddressData.CITY, node.getChildNodes());
        this.city = DomNodeHelper.getTextNodeValue(cityNode);
        final stateNode : Node = DomSearchHelper.getNode(StreetAddressData.STATE, node.getChildNodes());
        this.state = DomNodeHelper.getTextNodeValue(stateNode);
        final codeNode : Node = DomSearchHelper.getNode(StreetAddressData.CODE, node.getChildNodes());
        this.code = DomNodeHelper.getTextNodeValue(codeNode);
        final countryNode : Node = DomSearchHelper.getNode(StreetAddressData.COUNTRY, node.getChildNodes());
        this.country = DomNodeHelper.getTextNodeValue(countryNode);
        this.log();
    }

    private function _newStreetAddress2(streetAddress : StreetAddress) : Void {
        this.id = streetAddress.getId();
        this.name = streetAddress.getName();
        this.street = streetAddress.getStreet();
        this.city = streetAddress.getCity();
        this.state = streetAddress.getState();
        this.code = streetAddress.getCode();
        this.country = streetAddress.getCountry();
        this.isDefaultField = streetAddress.isDefault();
        this.log();
    }

    private function _newStreetAddress3(request : HttpServletRequest) : Void {
        this.setId(request.getParameter(StreetAddressData.ID));
        this.setName(request.getParameter(StreetAddressData.NAME));
        this.setStreet(request.getParameter(StreetAddressData.STREET));
        this.setCity(request.getParameter(StreetAddressData.CITY));
        this.setState(request.getParameter(StreetAddressData.STATE));
        this.setCode(request.getParameter(StreetAddressData.CODE));
        this.setCountry(request.getParameter(StreetAddressData.COUNTRY));
        this.log();
    }

    private function _newStreetAddress4(name : String, street : String, city : String, state : String, code : String, country : String) : Void {
        this.name = name;
        this.street = street;
        this.city = city;
        this.state = state;
        this.code = code;
        this.country = country;
        this.log();
    }

    private function _newStreetAddress5(address : HashMap<Dynamic, Dynamic>) : Void {
        this.id = (cast address.get(StreetAddressData.ID) : String);
        this.name = (cast address.get(StreetAddressData.NAME) : String);
        this.street = (cast address.get(StreetAddressData.STREET) : String);
        this.city = (cast address.get(StreetAddressData.CITY) : String);
        this.state = (cast address.get(StreetAddressData.STATE) : String);
        this.code = (cast address.get(StreetAddressData.CODE) : String);
        this.country = (cast address.get(StreetAddressData.COUNTRY) : String);
        var def : String = (cast address.get(StreetAddressData.DEFAULT) : String);
        if (def != null && Reflect.compare(def, StreetAddressData.DEFAULT) == 0) {
            this.isDefaultField = true;
        } else {
            this.isDefaultField = false;
        }
        this.log();
    }

    private function log() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
            this.logUtil.putF("Created Address: \n" + this.toHashMap(), this, "log");
        }
    }

    public function setId(id : String) : Void {
        this.id = id;
    }

    public function setName(name : String) : Void {
        this.name = name;
    }

    public function setStreet(value : String) : Void {
        this.street = value;
    }

    public function setCity(value : String) : Void {
        this.city = value;
    }

    public function setState(value : String) : Void {
        this.state = value;
    }

    public function setCode(value : String) : Void {
        this.code = value;
    }

    public function setCountry(value : String) : Void {
        this.country = value;
    }

    public function getName() : String {
        return this.name;
    }

    public function getStreet() : String {
        return this.street;
    }

    public function getCity() : String {
        return this.city;
    }

    public function getState() : String {
        return this.state;
    }

    public function getCode() : String {
        return this.code;
    }

    public function getCountry() : String {
        return this.country;
    }

    public function getId() : String {
        return this.id;
    }

    public function isDefault() : Bool {
        return this.isDefaultField;
    }

    public function isEmpty() : Null<Bool> {
        final EMPTY_STRING : String = StringUtil.getInstance().EMPTY_STRING;
        if (this.getName() == null && jre.lang.JavaObject.compareTo(this.getName(), EMPTY_STRING) == 0 && this.getStreet() == null && jre.lang.JavaObject.compareTo(this.getStreet(), EMPTY_STRING) == 0 && this.getCity() == null && jre.lang.JavaObject.compareTo(this.getCity(), EMPTY_STRING) == 0 && this.getState() == null && jre.lang.JavaObject.compareTo(this.getState(), EMPTY_STRING) == 0 && this.getCode() == null && jre.lang.JavaObject.compareTo(this.getCode(), EMPTY_STRING) == 0 && this.getCountry() == null && jre.lang.JavaObject.compareTo(this.getCountry(), EMPTY_STRING) == 0) {
            return true;
        }
        return false;
    }

    public function isValid() : Null<Bool> {
        final EMPTY_STRING : String = StringUtil.getInstance().EMPTY_STRING;
        if (this.getName() == null || jre.lang.JavaObject.compareTo(this.getName(), EMPTY_STRING) == 0 || this.getStreet() == null || jre.lang.JavaObject.compareTo(this.getStreet(), EMPTY_STRING) == 0 || this.getCity() == null || jre.lang.JavaObject.compareTo(this.getCity(), EMPTY_STRING) == 0 || this.getState() == null || jre.lang.JavaObject.compareTo(this.getState(), EMPTY_STRING) == 0 || this.getCode() == null || jre.lang.JavaObject.compareTo(this.getCode(), EMPTY_STRING) == 0 || this.getCountry() == null || jre.lang.JavaObject.compareTo(this.getCountry(), EMPTY_STRING) == 0) {
            return false;
        }
        return true;
    }

    public function validationInfo() : String {
        final stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("Address Failed To Validate - All fields must contain data.<br></br>");
        var stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
        if (!stringValidationUtil.isValidRequired(this.getName(), StreetAddressData.MIN, StreetAddressData.MAX)) {
            stringBuffer.append("Please enter a valid name");
            stringBuffer.append("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired(this.getStreet(), StreetAddressData.MIN, StreetAddressData.MAX)) {
            stringBuffer.append("Please enter a valid street");
            stringBuffer.append("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired(this.getCity(), StreetAddressData.MIN, StreetAddressData.MAX)) {
            stringBuffer.append("Please enter a valid city");
            stringBuffer.append("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired(this.getState(), StreetAddressData.MIN, StreetAddressData.MAX)) {
            stringBuffer.append("Please enter a valid state");
            stringBuffer.append("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired(this.getCode(), StreetAddressData.MIN, StreetAddressData.MAX)) {
            stringBuffer.append("Please enter a valid zipcode");
            stringBuffer.append("<br></br>");
        }
        if (!stringValidationUtil.isValidRequired(this.getCountry(), StreetAddressData.MIN, StreetAddressData.MAX)) {
            stringBuffer.append("Please enter a valid country");
            stringBuffer.append("<br></br>");
        }
        return Std.string(stringBuffer);
    }

    private function toValidationInfoDoc() : Document {
        return null;
    }

    private function toValidationInfoNode(document : Document) : Node {
        try {
            var node : Node = document.createElement(StreetAddressData.FORM);
            node.appendChild(this.toXmlNode(document));
            return node;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "toValidationInfoNode", e);
            }
            return null;
        }
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(StreetAddressData.ID, this.id);
        hashMap.put(StreetAddressData.NAME, this.name);
        hashMap.put(StreetAddressData.STREET, this.street);
        hashMap.put(StreetAddressData.CITY, this.city);
        hashMap.put(StreetAddressData.STATE, this.state);
        hashMap.put(StreetAddressData.CODE, this.code);
        hashMap.put(StreetAddressData.COUNTRY, this.country);
        return hashMap;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var stringUtil : StringUtil = StringUtil.getInstance();
        var hashMap : HashMap<Dynamic, Dynamic> = this.toHashMap();
        var keySet : Set<Dynamic> = hashMap.keySet();
        var keyArray : haxe.ds.Vector<Any> = keySet.toArray();
        var size : Int = keyArray.length;
        var node : Node = document.createElement(StreetAddressData.ADDRESS);
        for (i in 0...size) {
            var name : String = (cast keyArray[i] : String);
            var value : String = stringUtil.getNonNull((cast hashMap.get(name) : String));
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        return node;
    }

}

