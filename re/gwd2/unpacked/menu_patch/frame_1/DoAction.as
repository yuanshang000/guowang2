function attach()
{
   removeMovieClip(menumc);
   attachMovie("FLV","flvmc",1);
}
function op()
{
   removeMovieClip(menumc);
   attachMovie("OP_mc","opmc",1);
}
function menu()
{
   removeMovieClip(flvmc);
   attachMovie("Menu_mc","menumc",1);
}
function remove()
{
   removeMovieClip(this);
}
System.security.allowDomain("*");
System.security.allowInsecureDomain("*");
