Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617279;
	b=xg0MiVA/Py1w+sEj/7meuqtAKboS7o6KQuUATdnCuTyATxz6Jx8SD4o1pxhWnlqWBKZz
	 fIttJnl6oWVvE202HYdyDqbx4TbEW7Y5I7hjkI0Oj0tRFN/CRpkMDs/ZYnMdebalcaFLF
	 dOuReqJbAM20EEXAgnsTwAgNCRz03YiKqpm7KI/cY4L/uYGfr9UknNpi/NfXNuAMqHyaz
	 /ECwXo5Hwe7G7od9ph+rXIhl8DgXy1znXjTXi+rJvlGSgFYk2TVXv7pwScfxheuBJh7Sd
	 JwKufA7r8t5+Rbx4RcB+VslMWkEx9l4KcTHLzeLwaQs/urvaiUK5MjVnf7gsmCnLrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8dkFvVndn+zdwksoaF8N4OuRnLrKTPeLxVTaRFRMKns=;
	b=oc896LDc2gXjLJ4hOVku+uHyuVTYBNzc6JofR1VrTqKPOjIwiRlMIBKqezTA+MfT81GR
	 vhWwNBp6tBr6MtvMoGqOmcZpcLRXF4H6akJ/NzfnNAW1mLMxRm6N8w5mONvjx+exFemNW
	 YiialaHiGd2RwLVOvRKKp5cv3Fwx08FBmpgVvg67XkKRZVjgL9Jg4MCmQZS8TpEQvAwDv
	 jcE3mtDM6YTVh4G6Fo5hTVdUHrh+t7eyP8L39IJRgP4q76Xg1BBdaKFT7sTweEOJVlKVh
	 VUf0cllDIuAXw01he8UK5cdOrjb9MPBpunagB/hpMkj+avGpmtpryh9hIplsUReKCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOW8g+I2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E250D606A32E;
	Fri, 18 Dec 2026 18:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOW8g+I2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A0E1F000D9;
	Fri, 18 Dec 2026 18:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617278;
	bh=8dkFvVndn+zdwksoaF8N4OuRnLrKTPeLxVTaRFRMKns=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lOW8g+I2PjxrLD8VAbVs34kbqbmCyaC9z0wlINO2PDA123YYcZN35uFLJ9UjD6qyT
	 sahwyUdKebtFXl2JAqfKhnE0R1/PGCge44c+bZl+Zk9ebHnXQ22EA50m+4CS1gXBK1
	 CzEgfc2MzEtnlG7PRTBVOIZM4zdE8eBYotosfe4t3VDoyEjS05l7fiwvY8IULw6MIx
	 KMKX/fPsMeoe8ooQ5NIMOYLSkKqM87/QYFc6bx7hhYDgsia5k/wCd2JHr0jIuRpUcK
	 IP7ssbDHJ2o8f78bfXrdOj1X4pwLAifpu8JTIh025dSEnraIELcHf01RQdIHFHGGE7
	 tGmxWgDhLfe+g==
Date: Fri, 18 Dec 2026 18:07:53 +0000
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
Message-ID: <20261218-pronto-upstairs-45669fb97c6c@spud>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
 <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
 <20261216-stable-armband-4ce0434a3c39@spud>
 <ayQLEmTslNv2t6iR@ninjato>
 <20261217-subpanel-removing-496d67cbf16f@spud>
 <ayRNIejV8QXbcm_i@shikoro>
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
	protocol="application/pgp-signature"; boundary="EkovMIE01IGG8/bl"
Content-Disposition: inline
In-Reply-To: <ayRNIejV8QXbcm_i@shikoro>

--EkovMIE01IGG8/bl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 09:59:17PM +0100, Wolfram Sang wrote:
>=20
> > > > > +  - if:
> > > > > +      properties:
> > > > > +        compatible:
> > > > > +          contains:
> > > > > +            enum:
> > > > > +              - renesas,rcar-gen5-wdt
> > > > > +    then:
> > > > > +      properties:
> > > > > +        resets:
> > > > > +          minItems: 2
> > > > > +        reset-names:
> > > > > +          minItems: 2
> > > > > +      required:
> > > > > +        - reset-names
> > > >=20
> > > > Same here, "else: properties: resets: maxItems: 1".
> > >=20
> > > "reset-names", too, I'd think?
> >=20
> > Yeah.
>=20
> I forgot my own commit message of this patch:
>=20
> "It might be that we find out that older SoCs also have two resets
> actually, so those are not fixed to one reset max yet."

If/When it is discovered, the condition can be amended with much hassle.

--EkovMIE01IGG8/bl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV2dgAKCRB4tDGHoIJi
0m/pAQD/c20fslsnMI1mkW007do9NXsClsFC14+uQy/E34SGpgEApdymdaDpZMIw
+exFk+CKKGw8PhYxFEfT/ITHvWCd4g0=
=WAis
-----END PGP SIGNATURE-----

--EkovMIE01IGG8/bl--
