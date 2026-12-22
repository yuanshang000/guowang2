on(press, keyPress "x"){
   if(_global.Config.root.SkillNote != undefined)
   {
      _global.Config.root.maskmc.act = true;
      removeMovieClip(_global.Config.root.SkillNote);
   }
   if(_global.Config.root.maskmc.act)
   {
      attach("Skill_mc");
   }
}
