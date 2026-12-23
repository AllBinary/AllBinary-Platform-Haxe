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
import jre.util.List;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FUB_InvalidContentTypeException_1okf0ap;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class MultipartRequestParams extends RequestParams {
    public var logUtil_MultipartRequestParams : LogUtil;
    private var special : Bool;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(MultipartRequestParams);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "HttpServletRequest" : (args[0] == null || Std.isOfType(args[0], HttpServletRequest)))) {
            final request : HttpServletRequest = args[0];
            super();
        this.logUtil_MultipartRequestParams = LogUtil.getInstance();
        this.special = false;
            this._newMultipartRequestParams0(request);
        }
        else if (args.length == 1) {
            final pageContext : PageContext = args[0];
            super();
        this.logUtil_MultipartRequestParams = LogUtil.getInstance();
        this.special = false;
            this._newMultipartRequestParams1(pageContext);
        }
    }

    private function _newMultipartRequestParams0(request : HttpServletRequest) : Void {
        this.processMultipartRequest(request);
    }

    private function _newMultipartRequestParams1(pageContext : PageContext) : Void {
        this.processMultipartRequest((cast pageContext.getRequest() : HttpServletRequest));
    }

    public function setSpecial() : Void {
        this.special = true;
    }

    private function processMultipartRequest(request : HttpServletRequest) : Void {
        try {
            var specialRequest : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
            var multipartRequestList : List<Dynamic> = AbFileUploadFactory.getInstance().getFileItemStreamList(request);
            if (multipartRequestList != null) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)) {
                    this.logUtil_MultipartRequestParams.putF("FileItem List Size: " + multipartRequestList.size(), this, "processMultipartRequest()");
                }
                final fileItemArray : haxe.ds.Vector<Any> = multipartRequestList.toArray();
                final size : Int = fileItemArray.length;
                for (index in 0...size) {
                    var fileItem : FileItem = (cast fileItemArray[index] : FileItem);
                    var name : String = fileItem.getName();
                    if (StringValidationUtil.getInstance().isEmpty(name)) {
                        specialRequest.put(fileItem.getFieldName(), fileItem.getString());
                    } else {
                        specialRequest.put(fileItem.getFieldName(), fileItem);
                    }
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)) {
                    this.logUtil_MultipartRequestParams.putF("Special Request Data: " + Std.string(specialRequest), this, "processMultipartRequest()");
                }
                this.setSpecial();
                this.setMap(specialRequest);
            }
        } catch (e : InvalidContentTypeException) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)) {
                this.logUtil_MultipartRequestParams.putF("Using Normal RequestParams", this, "processMultipartRequest()");
            }
            super.setMap(request.getParameterMap());
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUESTERROR)) {
                this.logUtil_MultipartRequestParams.putF("Should Not Occur", this, "processMultipartRequest()");
            }
            super.setMap(request.getParameterMap());
        }
    }

    // throws Exception
    public override function toHashMap() : HashMap<Dynamic, Dynamic> {
        if (this.special) {
            return (cast this.getMap() : HashMap<Dynamic, Dynamic>);
        } else {
            return super.toHashMap();
        }
    }

}

