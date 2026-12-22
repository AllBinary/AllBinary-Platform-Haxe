// Generated Code Do Not Modify
package org.osgi.framework;


interface Bundle {
    function getSymbolicName() : String;

    function start(...args : Dynamic) : Dynamic;

    // throws BundleException
    function start_() : Void;

    // throws BundleException
    function start_int(options : Int) : Void;

}

