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
package org.allbinary.logic.communication.log;

import org.allbinary.logic.string.StringUtil;
import jre.io.IOException;
import org.apache.xmlrpc.XmlRpcClient;
import org.apache.xmlrpc.XmlRpcException;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient;
import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonSeps;
import org.allbinary.util.ABHashtable;

class XmlRpcRemoteLogClient extends XmlRpcAbeClient {
    private final noCrypt : NoCrypt;
    public function new(clientInfo : AbeClientInformationInterface) {
        super(clientInfo, "SSLLogServ.logUtil");
        this.noCrypt = new NoCrypt();
    }

    // throws Exception
    public override function get_Any(anyType : Any) : Any {
        try {
            var param : BasicArrayList = new BasicArrayListD();
            var serverUrl : String = getClientInfo().getLicenseServer(this.getServer());
            var index : Int = serverUrl.lastIndexOf("/");
            serverUrl = serverUrl.substring(0, index + 1) + "logservssl.php";
            final xmlRpcClient : XmlRpcClient = new XmlRpcClient(serverUrl);
            this.setClient(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
            var hashtable : ABHashtable<Any, Any> = (cast anyType : ABHashtable<Any, Any>);
            param.add(hashtable);
            var result : Any = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, this.noCrypt);
            trace(CommonLabels.getInstance().RESULT_ + CommonSeps.getInstance().NEW_LINE + Std.string(result));
            return result;
        } catch (e : IOException) {
            trace("IOException Trying Other Servers");
            if (!jre.lang.JavaString.startsWith(e.message, HOST_NOT_RESOLVED)) {
                return this.tryAnother(anyType);
            } else {
                throw new jre.lang.JavaException(HOST_NOT_RESOLVED_MSG);
            }
        } catch (e : XmlRpcException) {
            return this.tryAnother(anyType);
        } catch (e : haxe.Exception) {
            return this.tryAnother(anyType);
        }
    }

}

