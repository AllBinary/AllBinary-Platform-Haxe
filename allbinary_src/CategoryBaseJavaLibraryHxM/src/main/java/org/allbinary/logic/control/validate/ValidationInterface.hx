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
package org.allbinary.logic.control.validate;

import org.w3c.dom.Document;
import org.w3c.dom.Node;

interface ValidationInterface {
    function isValid(...args : Dynamic) : Dynamic;

    // throws Exception
    function isValid_() : Null<Bool>;

    // throws Exception
    function toValidationInfoNode(document : Document) : Node;

    // throws Exception
    function toValidationInfoDoc() : Document;

    function validationInfo(...args : Dynamic) : Dynamic;

    // throws Exception
    function validationInfo_() : String;

}

