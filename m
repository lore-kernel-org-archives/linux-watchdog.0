Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535866;
	b=OB6m++VQX3DNn0eDy8k2ztshTvMljP6/lOzJviGxUROq17hfk1iHT8AGg/dPTZbkrzlK
	 hdEpxH3o8hL7GI0wLmGraNDH7AhZyIw4qWP+o7nSLNBo1XsOiKO1BXs9F5nja5/Qh8mxC
	 LPbNezgEJCixXsBiQZjx0RvdWHqEbjGkG/bz7IQjGGNaOuUPh9Sl+3Po3RcHR5Sul/q8f
	 7gPYTTaqAefuzhmJFvo3hjAkfcAjV9x4rveOgfgDNpktWYD3Ua+WUaMoD9xVBqM7nfzAn
	 MLMSTUGwsKqObCHob8yesFchPUWNPu3UcTnjJmlj7mA9p9SpmZaoUwBLhT0CAJjJg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CFyYVf+T4wy/IDA4wnfHc4tK753VL6cAiXNS0o0TOJQ=;
	b=uiKv/E79lp31NKoBGFzGOvoL1Ls+t1PFx0yezN6bjvYLjDB+ieWqQ1lxsIxwdfA0qFyj
	 WtIy77RmgbvDZ1v1tQx24RhXGoq8Gf+1huyb5W8/DWYlFLg8YF08NYYgElNi2HTcxkjJE
	 gCgukXMiGlOMkxINdX29JJFa6KzInGxD4djzDxkQIi+oRolLMiostJatmBFwsh8x09m3A
	 hm3YW6r11HzXjjd9US+kAZrp+sEcfFIeB3JNOsIWsm7pQeuBTIZTYQ4zvCk2Ay7XyEhlL
	 3YZzelPNXENU0+hA4ONDkAUMAPU/Zn/M1WMcPrCHg8s8U8JT/p+jqzoKRMGttbEvpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5hoJXec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FBE606A681;
	Thu, 17 Dec 2026 19:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5hoJXec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C671F000D9;
	Thu, 17 Dec 2026 19:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535866;
	bh=CFyYVf+T4wy/IDA4wnfHc4tK753VL6cAiXNS0o0TOJQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f5hoJXec9F6XtH7fJ7dHiv4zG0AT/xUUtvPPmFPzhD89TLPNulYCcAN+BcjoLDiTH
	 D++LOPuTR1IPsEZj4kcbFTQP76fyivekdyjEyKhgXmSQgWhzCttOMkV1lg5fxlWt+m
	 VpfFMyTb1FnTwlRPpp3B8kn/3sbNbtuqXSat1E26GKk8zC0ErDlJw6aOMluU04avW5
	 bGE/ljDCpCt40/bJ/lR7VpinL4KEZ3EhlvdOMjongoLHROon1XsaedY8stGidvHQWa
	 8Vy9qI9dYEPbwZluUSyy86g1mMdmBwjWv7bY2Yf50k/bn/CY/q3seGAvTQvya5T/3l
	 Esd+h/uISE6bg==
Date: Thu, 17 Dec 2026 19:31:02 +0000
From: Conor Dooley <conor@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <20261217-subpanel-removing-496d67cbf16f@spud>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
 <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
 <20261216-stable-armband-4ce0434a3c39@spud>
 <ayQLEmTslNv2t6iR@ninjato>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="W8lKJnrgpWw13qKj"
Content-Disposition: inline
In-Reply-To: <ayQLEmTslNv2t6iR@ninjato>

--W8lKJnrgpWw13qKj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 05:17:26PM +0100, Wolfram Sang wrote:
> Hi Conor,
>=20
> > > +  - if:
> > > +      properties:
> > > +        compatible:
> > > +          contains:
> > > +            enum:
> > > +              - renesas,rcar-gen5-wdt
> > > +    then:
> > > +      properties:
> > > +        resets:
> > > +          minItems: 2
> > > +        reset-names:
> > > +          minItems: 2
> > > +      required:
> > > +        - reset-names
> >=20
> > Same here, "else: properties: resets: maxItems: 1".
>=20
> "reset-names", too, I'd think?

Yeah.

>=20
> Thanks for your support!
>=20
>    Wolfram
>=20



--W8lKJnrgpWw13qKj
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4dgAKCRB4tDGHoIJi
0mJiAP90UDdf0C9UZoV2Ld2YzNZlyZtT5ixVXl0Lgk9Nl+iP7gD+JooRWz+33qOb
GYdsgRMyi0SeHCj+xfRyvmBPNjwv4ws=
=H3JB
-----END PGP SIGNATURE-----

--W8lKJnrgpWw13qKj--
