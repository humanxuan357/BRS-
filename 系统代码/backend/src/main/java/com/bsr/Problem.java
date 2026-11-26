package com.bsr;
public class Problem extends RuntimeException {
 public final int status;
 public Problem(int status,String message){super(message);this.status=status;}
 public static void require(boolean ok,String msg){if(!ok)throw new Problem(409,msg);}
 public static void authorize(boolean ok,String msg){if(!ok)throw new Problem(403,msg);}
}
