#include "common.h"

struct vf
{
	float4	hpos	: POSITION;
	float2	tc0		: TEXCOORD0;	// base
	float4	tc1		: TEXCOORD1;	// spot projection / lmap
	float2	tc2		: TEXCOORD2;	// attenuation
	float2	tc3		: TEXCOORD3;	// detail
	float4	color	: COLOR0;
};

vf main (v_lmap v)
{
	vf		o;

	o.hpos	= mul				(m_VP, v.P);				// xform, input in world coords
	o.tc0	= unpack_tc_base	(v.uv0,v.T.w,v.B.w);		// copy tc
	o.color	= calc_spot			(o.tc1,o.tc2,v.P,unpack_normal(v.N));
	o.tc3	= o.tc0*dt_params;								// detail tc

	return	o;
}
