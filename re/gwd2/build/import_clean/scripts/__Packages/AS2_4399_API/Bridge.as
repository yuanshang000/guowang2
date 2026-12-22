class AS2_4399_API.Bridge
{
   var _4399_ad_id;
   var b3c3d29f19dae588;
   var _logOutCallBackFunc;
   var _getServerTimeCallBackFunc;
   var _delItemCallBackFunc;
   var _packageErrorCallBackFunc;
   var _getPackageCallBackFunc;
   var _noticeTypeCallBackFunc;
   var _getPayPacCallBackFunc;
   var _buyCallBackFunc;
   var _getFreePacCallBackFunc;
   var _addItemsCallBackFunc;
   var _updateItemCallBackFunc;
   var _modifyExCallBackFunc;
   var _noticeSetExFlagCallBackFunc;
   var _getBalanceCallBackFunc;
   var _incMoneyInsCallBackFunc;
   var _payErrorInsCallBackFunc;
   var _decMoneyInsCallBackFunc;
   var _getBalanceInsCallBackFunc;
   var _payMoneyInsCallBackFunc;
   var _getPaiedMoneyCallBackFunc;
   var _saveDataCallBackFunc;
   var _getDataCallBackFunc;
   var _netSaveErrorCallBackFunc;
   var _netGetErrorCallBackFunc;
   var _getListCallBackFunc;
   var _loginCallBackFunc;
   var _getIsLogCallBackFunc;
   var oldHitTest;
   var _closePanelCallBackFunc;
   static var eb7560c4326bb0e1;
   var bfc9efbc39790568 = 0;
   var ea9e2aece3ec241a = 1000;
   var bf443b797ef8a66b = 20;
   static var _instance = null;
   var c75362407e1d1b80 = false;
   var joinDataObj = new Object();
   function Bridge()
   {
      if(!AS2_4399_API.Bridge.eb7560c4326bb0e1)
      {
         throw new Error("创建出错,请使用getInstance()方法创建!!!!");
      }
      this._4399_ad_id = "92d6cef76cd06829e088932fe9fd819b";
      _root.focusManager.enabled = false;
      this.b3c3d29f19dae588 = true;
      this["eb1b46c8010aa5ad"] = _root["_url"];
      _global["a98d2fd99c02e856"] = "saveProcessFunc";
      this["fbd7da769c92ba10"] = this["d64237efc16b5087"];
      this["d0fab3732a5cbcd1"] = _global["NaN"];
      _root["_lockroot"] = true;
      this.movieClipTest();
      System.security["allowDomain"]("*");
      System.security["allowInsecureDomain"]("*");
      this["aa3ffaf149b351f6"]();
   }
   static function getInstance()
   {
      AS2_4399_API.Bridge.eb7560c4326bb0e1 = true;
      if(AS2_4399_API.Bridge._instance == null)
      {
         AS2_4399_API.Bridge._instance = new AS2_4399_API.Bridge();
      }
      AS2_4399_API.Bridge.eb7560c4326bb0e1 = false;
      return AS2_4399_API.Bridge._instance;
   }
   function userLogOut(callBackContext, callBackFunc)
   {
      this._logOutCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this["d3516d9c87124bd4"]({func:"userLogOut",param:null});
   }
   function getServerTime(callBackContext, callBackFunc)
   {
      this._getServerTimeCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this["d3516d9c87124bd4"]({func:"getServerTime",param:null});
   }
   function noticeUserLogOut(callBackContext, callBackFunc)
   {
      this._logOutCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function showShopUi()
   {
      this["d3516d9c87124bd4"]({func:"showShopUi",param:null});
   }
   function consumeItemFun(proId, callBackContext, callBackFunc, errorBackFunc)
   {
      this._delItemCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      this["d3516d9c87124bd4"]({func:"consumeItemFun",param:[proId]});
   }
   function getPackageInfoFun(callBackContext, callBackFunc, errorBackFunc, pageNum, curPage, typeId, exFlag, sn)
   {
      this._getPackageCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(isNaN(pageNum) || pageNum == undefined)
      {
         pageNum = 10;
      }
      if(isNaN(curPage) || curPage == undefined)
      {
         curPage = 1;
      }
      if(typeId == undefined || typeId == "")
      {
         typeId = "0";
      }
      if(exFlag == undefined)
      {
         exFlag = null;
      }
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"getPackageInfoFun",param:[pageNum,curPage,typeId,exFlag,sn]});
   }
   function getShopItemsFun(idsAry, callBackContext, callBackFunc, errorBackFunc, sn)
   {
      this._getPackageCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"getShopItemsFun",param:[idsAry,sn]});
   }
   function getNoticeTypeFun(callBackContext, callBackFunc, errorBackFunc)
   {
      this._noticeTypeCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
   }
   function getPayPacInfoFun(callBackContext, callBackFunc, errorBackFunc, pageNum, curPage, typeId)
   {
      this._getPayPacCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(isNaN(pageNum) || pageNum == undefined)
      {
         pageNum = 8;
      }
      if(isNaN(curPage) || curPage == undefined)
      {
         curPage = 1;
      }
      if(typeId == undefined || typeId == "")
      {
         typeId = "0";
      }
      this["d3516d9c87124bd4"]({func:"getPayPacInfoFun",param:[pageNum,curPage,typeId]});
   }
   function buyProFun(proId, count, callBackContext, callBackFunc, errorBackFunc, sn)
   {
      this._buyCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"buyProFun",param:[proId,count,sn]});
   }
   function getFreePacInfoFun(callBackContext, callBackFunc, errorBackFunc, pageNum, curPage, typeId)
   {
      this._getFreePacCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(isNaN(pageNum) || pageNum == undefined)
      {
         pageNum = 0;
      }
      if(isNaN(curPage) || curPage == undefined)
      {
         curPage = 1;
      }
      if(typeId == undefined || typeId == "")
      {
         typeId = "0";
      }
      this["d3516d9c87124bd4"]({func:"getFreePacInfoFun",param:[pageNum,curPage,typeId]});
   }
   function removeItemsFun(dataAry, callBackContext, callBackFunc, errorBackFunc, sn)
   {
      this._delItemCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"removeItemsFun",param:[dataAry,sn]});
   }
   function addItemsFun(dataAry, callBackContext, callBackFunc, errorBackFunc, sn)
   {
      this._addItemsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"addItemsFun",param:[dataAry,sn]});
   }
   function updateItemProFun(dataObj, callBackContext, callBackFunc, errorBackFunc, sn)
   {
      this._updateItemCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"updateItemProFun",param:[dataObj,sn]});
   }
   function modifyExFun(callBackContext, callBackFunc, errorBackFunc, pId, exAry, sn)
   {
      this._modifyExCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._packageErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      if(sn == undefined)
      {
         sn = "";
      }
      this["d3516d9c87124bd4"]({func:"modifyExFun",param:[pId,exAry,sn]});
   }
   function setExFlagFun(dataAry)
   {
      this["d3516d9c87124bd4"]({func:"setExFlagFun",param:dataAry});
   }
   function noticeSetExFlagFun(callBackContext, callBackFunc)
   {
      this._noticeSetExFlagCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function getShopBalance(callBackContext, callBackFunc)
   {
      this._getBalanceCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function showGameList()
   {
      this["d3516d9c87124bd4"]({func:"showGameList",param:null});
   }
   function showRefer(score)
   {
      this["d3516d9c87124bd4"]({func:"openIntegralWin",param:[score]});
   }
   function showSort()
   {
      this["d3516d9c87124bd4"]({func:"openSortWin",param:null});
   }
   function incMoney(payMoneyVar, callBackContext, callBackFunc, errorBackFunc)
   {
      var _loc3_ = undefined;
      if(payMoneyVar == null || payMoneyVar.money == undefined || isNaN(Number(payMoneyVar.money)))
      {
         _loc3_ = 0;
      }
      else
      {
         _loc3_ = Number(payMoneyVar.money);
      }
      this._incMoneyInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._payErrorInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      this["d3516d9c87124bd4"]({func:"incMoney",param:[_loc3_]});
   }
   function decMoney(payMoneyVar, callBackContext, callBackFunc, errorBackFunc)
   {
      var _loc3_ = undefined;
      if(payMoneyVar == null || payMoneyVar.money == undefined || isNaN(Number(payMoneyVar.money)))
      {
         _loc3_ = 0;
      }
      else
      {
         _loc3_ = Number(payMoneyVar.money);
      }
      this._decMoneyInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._payErrorInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      this["d3516d9c87124bd4"]({func:"decMoney",param:[_loc3_]});
   }
   function getBalance(callBackContext, callBackFunc, errorBackFunc)
   {
      this._getBalanceInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._payErrorInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      this["d3516d9c87124bd4"]({func:"getBalance",param:null});
   }
   function payMoney(payMoneyVar, callBackContext, callBackFunc, errorBackFunc)
   {
      var _loc3_ = undefined;
      if(payMoneyVar == null || payMoneyVar.money == undefined || isNaN(Number(payMoneyVar.money)))
      {
         _loc3_ = 0;
      }
      else
      {
         _loc3_ = Number(payMoneyVar.money);
      }
      this._payMoneyInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._payErrorInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      this["d3516d9c87124bd4"]({func:"payMoney",param:[_loc3_]});
   }
   function getTotalPaiedFun(callBackContext, callBackFunc, errorBackFunc)
   {
      this._getPaiedMoneyCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this._payErrorInsCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,errorBackFunc);
      this["d3516d9c87124bd4"]({func:"paiedMoney",param:null});
   }
   function saveData(title, data, callBackContext, callBackFunc, ui, index)
   {
      if(ui == null || ui == undefined)
      {
         ui = true;
      }
      if(isNaN(index) || index == null || index == undefined)
      {
         index = 0;
      }
      if(callBackFunc == null || callBackFunc == undefined)
      {
         this._saveDataCallBackFunc = null;
      }
      else
      {
         this._saveDataCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      }
      var _loc6_ = "";
      try
      {
         _loc6_ = AS2_4399_API.JSON.stringify(data);
      }
      catch(ex)
      {
         _loc6_ = "";
      }
      if(_loc6_.length > 15000 && !this.isCloud())
      {
         var _loc5_ = false;
         var _loc4_ = Math.ceil(_loc6_.length / 15000);
         var _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            var _loc3_ = _loc6_.substr(_loc2_ * 15000,15000);
            if(_loc2_ == _loc4_ - 1)
            {
               _loc5_ = true;
            }
            this["d3516d9c87124bd4"]({func:"joinDataFun",param:[title,_loc3_,ui,index,_loc5_]});
            _loc2_ = _loc2_ + 1;
         }
         return undefined;
      }
      this["d3516d9c87124bd4"]({func:"saveData",param:[title,data,ui,index]});
   }
   function getData(callBackContext, callBackFunc, ui, index)
   {
      if(ui == null || ui == undefined)
      {
         ui = true;
      }
      if(isNaN(index) || index == null || index == undefined)
      {
         index = 0;
      }
      this._getDataCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this["d3516d9c87124bd4"]({func:"getData",param:[ui,index]});
   }
   function openSaveUI(title, data, saveContext, saveFunc, getContext, getFunc)
   {
      this._getDataCallBackFunc = AS2_4399_API.Delegate.create(getContext,getFunc);
      this._saveDataCallBackFunc = AS2_4399_API.Delegate.create(saveContext,saveFunc);
      this["d3516d9c87124bd4"]({func:"getList",param:[title,data]});
   }
   function netSaveErrorCallBack(callBackContext, callBackFunc)
   {
      this._netSaveErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function netGetErrorCallBack(callBackContext, callBackFunc)
   {
      this._netGetErrorCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function getListData(callBackContext, callBackFunc)
   {
      this._getListCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this["d3516d9c87124bd4"]({func:"getListData",param:null});
   }
   function setLogInCallBack(callBackContext, callBackFunc)
   {
      this._loginCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function testCtrl()
   {
   }
   function showLogPanel()
   {
      this.c75362407e1d1b80 = true;
      this["d3516d9c87124bd4"]({func:"showLogPanel",param:null});
   }
   function getIsLog(callBackContext, callBackFunc)
   {
      this._getIsLogCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
      this["d3516d9c87124bd4"]({func:"isLog",param:null});
   }
   function setMouseVisible(bol)
   {
      this["b3c3d29f19dae588"] = bol;
      this["d3516d9c87124bd4"]({func:"setMouseVisible",param:bol});
   }
   function d64237efc16b5087(_this)
   {
      if(this["e4d3c8dae30af559"])
      {
         return undefined;
      }
      if(_global["isNaN"](this["d0fab3732a5cbcd1"]))
      {
         var _loc3_ = int(Math.random() * (this["eb1b46c8010aa5ad"].length - 1));
         this["d0fab3732a5cbcd1"] = _global["setInterval"](this["eb6e12ff645833c7"],10000,this);
         this["d3516d9c87124bd4"]({func:"testCtrl",param:_loc3_});
      }
   }
   function fed9cd2755d7cec4(_this)
   {
      if(_this["a12b133b8fbe175d"])
      {
         return undefined;
      }
      _this["fbd7da769c92ba10"](_this);
   }
   function testReturn(ab608cc046f2a6e6)
   {
   }
   function f8f09b15319aa987()
   {
   }
   function eb6e12ff645833c7(_this)
   {
      this["e4d3c8dae30af559"] = true;
      _global["clearInterval"](_this["d0fab3732a5cbcd1"]);
      this["d0fab3732a5cbcd1"] = _global["NaN"];
      _global["clearInterval"](_this.e6da1a6af0171de);
      _this.e6da1a6af0171de = _global["NaN"];
      _this["fbd7da769c92ba10"] = _this["f8f09b15319aa987"];
      _this["dbf5037395bc606e"](_this);
   }
   function dbf5037395bc606e(_this)
   {
      if(!_global["isNaN"](_this["c4c7a96dcfb8feca"]))
      {
         return undefined;
      }
      if(!_global["isNaN"](_this["b187c02db544b64d"]))
      {
         _global["clearInterval"](_this["b187c02db544b64d"]);
         _this["b187c02db544b64d"] = _global["NaN"];
      }
      if(_global["isNaN"](_this["c4c7a96dcfb8feca"]))
      {
         _global["sdasdfa"]["_visible"] = false;
         _this["c4c7a96dcfb8feca"] = _global["setInterval"](_this["e22c03e0066c2e72"],120000,_this);
      }
   }
   function e22c03e0066c2e72(_this)
   {
      if(!_global["isNaN"](_this["c4c7a96dcfb8feca"]))
      {
         _global["clearInterval"](_this["c4c7a96dcfb8feca"]);
         _this["c4c7a96dcfb8feca"] = _global["NaN"];
      }
      _this["cae462c0ebcb71ee"] = false;
      _this["b3a2761d5a4f7adb"](_this);
      _this["b187c02db544b64d"] = _global["setInterval"](_this["dbf5037395bc606e"],10000,_this);
   }
   function movieClipTest()
   {
      if(_level0 === undefined && MovieClip.prototype.oldHitTest === undefined)
      {
         var realRootForReal = _root;
         MovieClip.prototype.oldHitTest = MovieClip.prototype.hitTest;
         MovieClip.prototype.hitTest = function(x, y, shapeflag)
         {
            if(arguments.length === 1)
            {
               return this.oldHitTest(x);
            }
            var _loc3_ = {x:x,y:y};
            realRootForReal.localToGlobal(_loc3_);
            return this.oldHitTest(_loc3_.x,_loc3_.y,shapeflag);
         };
      }
   }
   function aa3ffaf149b351f6()
   {
      this["c37864ff4479e34b"] = true;
      this["ce4c9f42e2ffaa63"]();
   }
   function ce4c9f42e2ffaa63()
   {
      if(!_global["isNaN"](this["e63c29045c8a275f"]))
      {
         _global["clearInterval"](this["e63c29045c8a275f"]);
      }
      this["e63c29045c8a275f"] = _global["setInterval"](this["f09af2a4ef356568"],20,this);
   }
   function f09af2a4ef356568(d75659655174056e, func)
   {
      if(d75659655174056e["bfc9efbc39790568"] >= d75659655174056e.ea9e2aece3ec241a)
      {
         d75659655174056e["c37864ff4479e34b"] = false;
         _global["clearInterval"](d75659655174056e["e63c29045c8a275f"]);
         d75659655174056e["e63c29045c8a275f"] = _global["NaN"];
      }
      d75659655174056e["bfc9efbc39790568"]++;
      if(_root["opaqueBackground"] != undefined)
      {
         d75659655174056e["edcaf13dba3b2f2c"](_root["opaqueBackground"]);
         _root["opaqueBackground"] = undefined;
         _global["clearInterval"](d75659655174056e["e63c29045c8a275f"]);
         d75659655174056e["e63c29045c8a275f"] = _global["NaN"];
         d75659655174056e["e10556125b999e44"] = true;
         d75659655174056e["c37864ff4479e34b"] = false;
      }
   }
   function edcaf13dba3b2f2c(a89bc777c9e57736)
   {
      this["af4051ff7219a088"] = "AS3_4399" + a89bc777c9e57736;
      this["f965131490d34b3e"] = "AS2_4399" + a89bc777c9e57736;
      if(this["a081f1078c34857b"] == null)
      {
         this["a081f1078c34857b"] = new LocalConnection();
      }
      this["d3516d9c87124bd4"]({func:"setMouseVisible",param:this.b3c3d29f19dae588});
      this["a081f1078c34857b"]["connect"](this["f965131490d34b3e"]);
      this["a081f1078c34857b"]["receiveHandler"] = AS2_4399_API.Delegate.create(this,this["d8c1aba5c38d0623"]);
      this["d3516d9c87124bd4"]({func:"connect",param:null});
   }
   function d8c1aba5c38d0623(obj)
   {
      if(obj != null && obj.func != null)
      {
         switch(obj.func)
         {
            case "userLoginOut":
               this._logOutCallBackFunc();
               break;
            case "closePanel":
               this["closePanelFun"](obj.param);
               break;
            case _global["a98d2fd99c02e856"]:
               this["saveProcessFunc"](obj.param[0],obj.param[1]);
               break;
            case "payProcessFunc":
               this["payProcessFunc"](obj.param[0],obj.param[1]);
               break;
            case "shopProcessFunc":
               this["shopProcessFunc"](obj.param[0],obj.param[1]);
               break;
            case "otherProcessFunc":
               this["otherProcessFunc"](obj.param[0],obj.param[1]);
               break;
            default:
               this[obj.func](obj.param);
         }
      }
   }
   function closePanelFun(ret)
   {
      this._closePanelCallBackFunc(ret);
   }
   function closePanelCallBack(callBackContext, callBackFunc)
   {
      this._closePanelCallBackFunc = AS2_4399_API.Delegate.create(callBackContext,callBackFunc);
   }
   function otherProcessFunc(type, ret)
   {
      var _loc0_ = null;
      if((_loc0_ = type) === "serverTimeEvent")
      {
         this._getServerTimeCallBackFunc(ret);
      }
   }
   function shopProcessFunc(type, ret)
   {
      switch(type)
      {
         case "delItemSuc":
            this._delItemCallBackFunc(ret);
            break;
         case "shopError":
            this._packageErrorCallBackFunc(String(ret));
            break;
         case "getPacakgeInfo":
            this._getPackageCallBackFunc(ret);
            break;
         case "addFreeItemSuc":
            this._addItemsCallBackFunc(ret);
            break;
         case "updateProSuc":
            this._updateItemCallBackFunc(ret);
            break;
         case "getFreePacakgeInfo":
            this._getFreePacCallBackFunc(ret);
            break;
         case "updateExtend":
            this._noticeSetExFlagCallBackFunc(ret);
            break;
         case "addItemSuc":
            this._buyCallBackFunc(ret);
            break;
         case "getPayPacakgeInfo":
            this._getPayPacCallBackFunc(ret);
            break;
         case "getTypeNotice":
            this._noticeTypeCallBackFunc(ret);
            break;
         case "modifyEx":
            this._modifyExCallBackFunc(ret);
      }
   }
   function payProcessFunc(type, ret)
   {
      switch(type)
      {
         case "logsuccess":
            if(this.c75362407e1d1b80)
            {
               this.c75362407e1d1b80 = false;
               break;
            }
            this._loginCallBackFunc(ret);
            break;
         case "incMoney":
            this._incMoneyInsCallBackFunc(ret);
            break;
         case "decMoney":
            if(this._decMoneyInsCallBackFunc != undefined)
            {
               this._decMoneyInsCallBackFunc(ret);
            }
            if(this._getBalanceCallBackFunc != undefined)
            {
               this._getBalanceCallBackFunc(ret);
            }
            break;
         case "getMoney":
            if(this._getBalanceInsCallBackFunc != undefined)
            {
               this._getBalanceInsCallBackFunc(ret);
            }
            if(this._getBalanceCallBackFunc != undefined)
            {
               this._getBalanceCallBackFunc(ret);
            }
            break;
         case "payMoney":
            this._payMoneyInsCallBackFunc(ret);
            break;
         case "paiedMoney":
            this._getPaiedMoneyCallBackFunc(ret);
            break;
         case "payError":
            this._payErrorInsCallBackFunc(ret);
      }
   }
   function saveProcessFunc(type, ret)
   {
      if(type == "isLog")
      {
         this._getIsLogCallBackFunc(ret);
      }
      else if(type == "logreturn")
      {
         this._loginCallBackFunc(ret);
      }
      else if(type == "getuserdata")
      {
         this._getDataCallBackFunc(ret);
      }
      else if(type == "saveuserdata")
      {
         if(this._saveDataCallBackFunc != null && this._saveDataCallBackFunc != undefined)
         {
            this._saveDataCallBackFunc(ret);
         }
      }
      else if(type == "getuserdatalist")
      {
         this._getListCallBackFunc(ret);
      }
      else if(type == "netSaveError")
      {
         this._netSaveErrorCallBackFunc();
      }
      else if(type == "netGetError")
      {
         this._netGetErrorCallBackFunc(ret);
      }
      else if(type == "joinData")
      {
         if(this.joinDataObj.data == undefined)
         {
            this.joinDataObj.data = ret.data;
         }
         else
         {
            this.joinDataObj.data += ret.data;
         }
         if(ret.endFlag == "1")
         {
            this.joinDataObj.index = ret.index;
            this.joinDataObj.datetime = ret.datetime;
            this.joinDataObj.title = ret.title;
            try
            {
               this.joinDataObj.data = AS2_4399_API.JSON.parse(String(this.joinDataObj.data));
            }
            catch(e:Error)
            {
               this.joinDataObj.data = "";
            }
            this._getDataCallBackFunc(this.joinDataObj);
            this.joinDataObj = new Object();
         }
      }
   }
   function d3516d9c87124bd4(obj)
   {
      if(obj == null || obj.func == null)
      {
         return undefined;
      }
      var _p = obj.param;
      switch(obj.func)
      {
         case "connect":
         case "setMouseVisible":
         case "testCtrl":
            break;
         case "isLog":
            this["saveProcessFunc"]("isLog",{name:this.localUserName(),uid:(this.isCloud() ? String(_root.uid) : "local")});
            break;
         case "showLogPanel":
            this["payProcessFunc"]("logsuccess",{name:this.localUserName(),uid:(this.isCloud() ? String(_root.uid) : "local")});
            break;
         case "getData":
            if(this.isCloud())
            {
               this["saveProcessFunc"]("getuserdata",this["cloudLoadData"](_p[1]));
            }
            else
            {
               this["saveProcessFunc"]("getuserdata",this["localLoadData"](_p[1]));
            }
            break;
         case "saveData":
            if(this.isCloud())
            {
               var _cok = this["cloudSaveData"](_p[0],_p[1],_p[3]);
               this["saveProcessFunc"]("saveuserdata",_cok);
            }
            else
            {
               this["localSaveData"](_p[0],_p[1],_p[3]);
               this["saveProcessFunc"]("saveuserdata",true);
            }
            break;
         case "joinDataFun":
            this["localJoinData"](_p[0],_p[1],_p[3],_p[4]);
            break;
         case "getList":
         case "getListData":
            if(this.isCloud())
            {
               this["saveProcessFunc"]("getuserdatalist",this["cloudListData"]());
            }
            else
            {
               this["saveProcessFunc"]("getuserdatalist",this["localListData"]());
            }
            break;
         case "getBalance":
            this["payProcessFunc"]("getMoney",0);
            break;
         case "paiedMoney":
            this["payProcessFunc"]("paiedMoney",{balance:0});
            break;
         case "getServerTime":
            this["otherProcessFunc"]("serverTimeEvent","2000-01-01 00:00:00");
            break;
         case "userLogOut":
            this["payProcessFunc"]("logsuccess",{name:this.localUserName(),uid:"local"});
            break;
         case "closePanel":
            this["closePanelFun"](null);
            break;
         default:
            break;
      }
   }
   // ---- 4399 云存档：通过 ExternalInterface 调 JS → Android 原生 HTTP ----
   function isCloud()
   {
      return _root.cloud == "1" && _root.uid != undefined && String(_root.uid) != "";
   }
   function cloudCall(name, a, b, c)
   {
      try
      {
         var _r = flash.external.ExternalInterface.call(name,a,b,c);
         if(_r != undefined && _r != null)
         {
            return String(_r);
         }
      }
      catch(e:Error)
      {
      }
      return "";
   }
   function cloudLoadData(index)
   {
      var _i = (index == undefined || index == null || isNaN(Number(index))) ? 0 : Number(index);
      var _d = this.cloudCall("gwd2CloudGet",_i);
      return {data:_d,index:_i,title:"",datetime:"",endFlag:"1"};
   }
   function cloudSaveData(title, value, index)
   {
      var _i = (index == undefined || index == null || isNaN(Number(index))) ? 0 : Number(index);
      var _r = this.cloudCall("gwd2CloudSave",_i,String(title),String(value));
      return _r == "1";
   }
   function cloudListData()
   {
      var _out = [];
      var _json = this.cloudCall("gwd2CloudList");
      if(_json == "" || _json == "0")
      {
         return _out;
      }
      try
      {
         var _arr = AS2_4399_API.JSON.parse(_json);
         if(_arr == null || _arr == undefined)
         {
            return _out;
         }
         var _k = 0;
         while(_k < _arr.length)
         {
            var _it = _arr[_k];
            if(_it != undefined && _it.index != undefined)
            {
               var _idx = Number(_it.index);
               if(_idx >= 0 && _idx < 3)
               {
                  _out.push({index:_idx,title:(_it.title == undefined ? "" : String(_it.title)),datetime:(_it.datetime == undefined ? "" : String(_it.datetime))});
               }
            }
            _k = _k + 1;
         }
      }
      catch(e)
      {
      }
      return _out;
   }
   // ---- 本地存档实现（模拟 4399 云存档的 index 语义） ----
   // index 0,1,2 = 3 个存档槽；3,4,5 = 对应槽的 itembag；7 = Updatas
   // 存档按账号（FlashVars user）分开保存
   function localAccount()
   {
      var _u = _root.user;
      if(_u == undefined || _u == null || String(_u) == "")
      {
         _u = "玩家";
      }
      return String(_u);
   }
   function localSo()
   {
      // SharedObject 名称只能用字母数字下划线：把账号转成 ASCII 码序列
      var _s = this.localAccount();
      var _k = "gwd2_save";
      var _i = 0;
      while(_i < _s.length)
      {
         _k += "_" + _s.charCodeAt(_i);
         _i = _i + 1;
      }
      return SharedObject.getLocal(_k,"/");
   }
   function localUserName()
   {
      return this.localAccount();
   }
   function localSaveData(title, value, index)
   {
      var _so = this.localSo();
      var _i = (index == undefined || index == null || isNaN(Number(index))) ? 0 : Number(index);
      _so.data["slot_" + _i] = {title:String(title),data:value};
      if(_i == 0 || _i == 1 || _i == 2)
      {
         // 槽位主数据写入时，同步记录“已使用”标记
         _so.data["used_" + _i] = String(title) == "Empty" ? false : true;
      }
      _so.flush();
   }
   // joinDataFun：大数据分块写入（>15000 字符时由 Bridge.saveData 自动拆分）
   // 分块内容是 JSON.stringify(原始字符串) 的片段，拼接后需 JSON.parse 还原
   function localJoinData(title, chunk, index, endFlag)
   {
      if(this._localJoinBuf == undefined || this._localJoinIndex != Number(index))
      {
         this._localJoinBuf = "";
         this._localJoinIndex = Number(index);
      }
      this._localJoinBuf += (chunk == undefined || chunk == null ? "" : String(chunk));
      if(String(endFlag) == "1")
      {
         var _orig = this._localJoinBuf;
         try
         {
            _orig = AS2_4399_API.JSON.parse(String(this._localJoinBuf));
         }
         catch(e)
         {
            _orig = this._localJoinBuf;
         }
         this["localSaveData"](title,_orig,index);
         this._localJoinBuf = "";
      }
   }
   function localLoadData(index)
   {
      var _so = this.localSo();
      var _i = (index == undefined || index == null || isNaN(Number(index))) ? 0 : Number(index);
      var _slot = _so.data["slot_" + _i];
      var _v = "";
      var _t = "Empty";
      if(_slot != undefined && _slot != null)
      {
         _v = _slot.data == undefined || _slot.data == null ? "" : String(_slot.data);
         _t = _slot.title == undefined || _slot.title == null ? "Empty" : String(_slot.title);
      }
      return {data:_v,index:_i,title:_t,datetime:"",endFlag:"1"};
   }
   // 返回 3 个槽的列表，格式与原版 callbackfunc 预期一致：
   // [{index:0,title:"名字_职业_等级",datetime:"..."}, ...]
   function localListData()
   {
      var _so = this.localSo();
      var _out = [];
      var _i = 0;
      while(_i < 3)
      {
         var _slot = _so.data["slot_" + _i];
         var _t = null;
         if(_slot != undefined && _slot != null && _slot.title != undefined)
         {
            _t = String(_slot.title);
         }
         if(_t != null && _t != "" && _t != "Empty")
         {
            _out.push({index:_i,title:_t,datetime:"",uid:"local"});
         }
         else if(_so.data["used_" + _i] == true && _t != "Empty")
         {
            // 占位：即使主数据被清空，只要标记还在就视为空槽，不显示
         }
         _i = _i + 1;
      }
      return _out;
   }
   function b3a2761d5a4f7adb(d75659655174056e)
   {
   }
   static function a5ce41e255a608030c(ab608cc046f2a6e6)
   {
      var _loc3_ = undefined;
      _loc3_ = "";
      var _loc1_ = 0;
      while(_loc1_ < ab608cc046f2a6e6.length)
      {
         _loc3_ += String.fromCharCode(ab608cc046f2a6e6[_loc1_]);
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
   function setFocusManager()
   {
      _root.focusManager.enabled = false;
   }
}
