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
package org.allbinary.logic.communication.http.request;

import jre.util.HashMap;
import jre.util.Map;
import jre.util.Set;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

//Note: if request is destroyed or messed up this will not work. Use fileRequestParams
class RequestParams {
    public var logUtil : LogUtil = LogUtil.getInstance();
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var map : Map<Dynamic, Dynamic>;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(RequestParams);
        if (args.length == 0) {
            this._newRequestParams0();
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "HttpServletRequest" : (args[0] == null || Std.isOfType(args[0], HttpServletRequest)))) {
            final request : HttpServletRequest = args[0];
            this._newRequestParams1(request);
        }
        else if (args.length == 1) {
            final pageContext : PageContext = args[0];
            this._newRequestParams2(pageContext);
        }
    }

    private function _newRequestParams0() : Void {
        this.logUtil.putF("New RequestParams Size: 0", this, this.commonStrings.CONSTRUCTOR);
    }

    private function _newRequestParams1(request : HttpServletRequest) : Void {
        this.map = request.getParameterMap();
        this.logUtil.putF("RequestParams Size: " + this.getMap().keySet().size(), this, this.commonStrings.CONSTRUCTOR);
    }

    private function _newRequestParams2(pageContext : PageContext) : Void {
        this.map = pageContext.getRequest().getParameterMap();
        this.logUtil.putF("Request Params Size: " + this.getMap().keySet().size(), this, this.commonStrings.CONSTRUCTOR);
    }

    public function setMap(map : Map<Dynamic, Dynamic>) : Void {
        this.map = map;
    }

    public function getMap() : Map<Dynamic, Dynamic> {
        return this.map;
    }

    private var KEY : String = "Key: ";
    private var VALUE : String = " Value: ";
    public function toXmlNode(document : Document) : Node {
        try {
            final node : Node = document.createElement(RequestData.REQUEST);
            final stringBuffer : StringMaker = new StringMaker();
            final keys : Set<Dynamic> = this.map.keySet();
            final keyArray : haxe.ds.Vector<Any> = keys.toArray();
            final size : Int = keyArray.length;
            for (i in 0...size) {
                var key : String = (cast keyArray[i] : String);
                var values : haxe.ds.Vector<String> = (cast this.map.get(key) : haxe.ds.Vector<String>);
                stringBuffer.delete(0, stringBuffer.length());
                stringBuffer.append(this.KEY);
                stringBuffer.append(key);
                stringBuffer.append(this.VALUE);
                stringBuffer.append(values[0]);
                this.logUtil.putF(Std.string(stringBuffer), this, "toXmlNode(document)");
                node.appendChild(ModDomHelper.createNameValueNodes(document, RequestData.PARAMETER, key, values[0]));
            }
            return node;
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode(document)", e);
            return null;
        }
    }

    // throws Exception
    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        var keys : Set<Dynamic> = this.map.keySet();
        var keyArray : haxe.ds.Vector<Any> = keys.toArray();
        var size : Int = keyArray.length;
        var stringBuffer : StringMaker = new StringMaker();
        for (i in 0...size) {
            var key : String = (cast keyArray[i] : String);
            var values : haxe.ds.Vector<String> = (cast this.map.get(key) : haxe.ds.Vector<String>);
            hashMap.put(key, values[0]);
        }
        stringBuffer.delete(0, stringBuffer.length());
        stringBuffer.append("RequestParams: ");
        stringBuffer.append(Std.string(this.map));
        stringBuffer.append("\ntoHashMap: ");
        stringBuffer.append(Std.string(hashMap));
        this.logUtil.putF(Std.string(stringBuffer), this, "toHashMap()");
        return hashMap;
    }

}

