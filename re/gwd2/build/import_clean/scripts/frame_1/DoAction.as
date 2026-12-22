function islogFunc($obj)
{
   _global.bridge.netSaveErrorCallBack(This,netSaveErrorFunc);
   _global.bridge.netGetErrorCallBack(This,netGetErrorFunc);
   if(_global.bridge)
   {
      payCaseObj = $obj;
      if(isUnlog)
      {
         _global.bridge.getIsLog(This,LoginCallBackFunc);
      }
      else
      {
         payMoneyFunc(payCaseObj);
      }
   }
}
function netSaveErrorFunc()
{
}
function LoginCallBackFunc(ret)
{
   if(ret == null)
   {
      payMoneyFunc({type:"login"});
   }
   else if(ret.name != undefined)
   {
      delete isUnlog;
      payMoneyFunc(payCaseObj);
      if(payCaseObj.logincallbackfunc != undefined)
      {
         payCaseObj.logincallbackfunc();
      }
   }
}
function setLoginCallBackFunc(ret)
{
   if(ret.name != undefined)
   {
      logUserObj = {name:ret.name,uid:ret.uid};
      delete isUnlog;
      payMoneyFunc(payCaseObj);
      if(payCaseObj.logincallbackfunc != undefined)
      {
         payCaseObj.logincallbackfunc();
      }
   }
   else
   {
      payCaseObj.unlogincallbackfunc();
   }
}
function setLogoutCallBackFunc(ret)
{
   // 离线版：登出/删档后不刷新页面（原版是 javascript:window.location.reload()）
}
function payMoneyFunc($obj)
{
   switch($obj.type)
   {
      case "islog":
         _global.bridge.getIsLog(This,$obj.callbackfunc);
         break;
      case "login":
         _global.bridge.showLogPanel();
         _global.bridge.setLogInCallBack(This,setLoginCallBackFunc);
         break;
      case "logout":
         _global.bridge.userLogOut(This,setLogoutCallBackFunc);
         break;
      case "islogout":
         _global.bridge.noticeUserLogOut(This,setLogoutCallBackFunc);
         break;
      case "game_list":
         _global.bridge.showGameList();
         break;
      case "server_time":
         _global.bridge.getServerTime(This,$obj.callbackfunc);
         break;
      case "money_get":
         _global.bridge.getBalance(This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : errorCallBackFun);
         break;
      case "money_dec":
         payMoneyVar.money = $obj.max;
         _global.bridge.decMoney(payMoneyVar,This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : errorCallBackFun);
         break;
      case "money_set":
         payMoneyVar.money = $obj.max;
         _global.bridge.incMoney(payMoneyVar,This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : errorCallBackFun);
         break;
      case "money_add":
         payMoneyVar.money = $obj.max;
         _global.bridge.payMoney(payMoneyVar,This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : errorCallBackFun);
         break;
      case "top_send":
         _global.bridge.showRefer($obj.score);
         break;
      case "top_show":
         _global.bridge.showSort();
         break;
      case "data_open":
         _global.bridge.openSaveUI($obj.title,$obj.data,This,$obj.savecallbackfunc,This,$obj.loadcallbackfunc);
         break;
      case "data_save":
         _global.bridge.saveData($obj.title,$obj.data,This,$obj.savecallbackfunc,$obj.ui,$obj.index);
         break;
      case "data_load":
         _global.bridge.getData(This,$obj.loadcallbackfunc,$obj.ui,$obj.index);
         break;
      case "shop_data":
         _global.bridge.getTotalPaiedFun(This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : errorCallBackFun);
         break;
      case "shop_open":
         _global.bridge.showShopUi();
         break;
      case "shop_get":
         _global.bridge.getShopBalance(This,$obj.callbackfunc);
         break;
      case "shop_del":
         _global.bridge.removeItemsFun($obj.list,This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : shopErrorCallBackFun);
         break;
      case "shop_nomoney":
         _global.bridge.getFreePacInfoFun(This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : shopErrorCallBackFun,$obj.max,$obj.page,$obj.typeid);
         break;
      case "shop_money":
         _global.bridge.getPayPacInfoFun(This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : shopErrorCallBackFun,$obj.max,$obj.page,$obj.typeid);
         break;
      case "shop_buy":
         _global.bridge.buyProFun($obj.id,$obj.max,This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : shopErrorCallBackFun);
         break;
      case "shop_bag":
         _global.bridge.getPackageInfoFun(This,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : shopErrorCallBackFun,pageNum,curPage,typeId,exAry);
         break;
      case "shop_type":
         _global.bridge.getShopItemsFun($obj.type,$obj.callbackfunc,$obj.errorfunc != undefined ? $obj.errorfunc : shopErrorCallBackFun);
   }
}
function errorCallBackFun(ret)
{
   switch(ret)
   {
      case 0:
         trace("* 0 * 请重试!若还不行,请重新登录!!");
         break;
      case 1:
         trace("* 1 * 程序有问题，请联系技术人员100584399!!");
         break;
      case 2:
         trace("* 2 * 请检查,目前传进来的值等于0!!");
         break;
      case 3:
         trace("* 3 * 游戏不存在或者没有支付接口!!");
         break;
      case 4:
         trace("* 4 * 余额不足!!");
         break;
      case 5:
         trace("* 5 * 出错了,请重新登录!");
   }
}
function shopErrorCallBackFun(ret)
{
   switch(ret)
   {
      case "10002":
         trace("* 10002 * 删除的道具不存在!");
         return undefined;
      case "90100":
         trace("* 90100 * 请求删除道具出错了!");
         return undefined;
      case "90101":
         trace("* 90101 * 获取背包当前列表出错了!");
         return undefined;
      case "90102":
         trace("* 90102 * 没有添加商城的Key!");
         return undefined;
      case "90103":
         trace("* 90103 * 根据物品id列表获取数据出错了!");
         return undefined;
      default:
   }
}
System.security.allowInsecureDomain("*");
System.security.allowDomain("*");
fscommand("trapallkeys",true);
Stage.showMenu = false;
Stage.align = "TL";
stopAllSounds();
_global.bridge = AS2_4399_API.Bridge.getInstance();
var payMoneyVar = AS2_4399_API.PayMoneyVar.getInstance();
var _4399_function_ad_id = "92d6cef76cd06829e088932fe9fd819b";
var _4399_function_store_id = "3885799f65acec467d97b4923caebaae";
var _4399_function_payMoney_id = "10f73c09b41d9f41e761232f5f322f38";
var _4399_function_gameList_id = "944c23f5e64a80647f8d0f3435f5c7a8";
var _4399_function_score_id = "d8c8d4731a33a0a581edc746e73eadc7200";
var _4399_function_shop_id = "30ea6b51a23275df624b781c3eb43ac6";
var payCaseObj = null;
var logUserObj = null;
var This = this;
// 离线版：Net=true 启用原版完整流程（标题动画 → 登录 → 3 存档槽 → 开场动漫 → 选职业）
// Bridge 已改为本地实现（localSaveData/localLoadData/localListData），不联网
var Net = true;
var isUnlog = true;
