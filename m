Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434095;
	b=eZm/SwOCFhp1jz8y+zea/W37UhfxAoDX2zDNMHBQ90tCHNa9WN+CMy4hMJM5P2dpGSUW
	 SuYSw1hexgvm0yEFm08QumoSxJDIL57feONQTnLaysvdkbhZLAkV+Wdv8q1Q3CcDBJ4j4
	 fepNV7gDZSvsfyJRb0KnCStnPrjTqGVDFsI+jjwdWzIUBWv98NeJEVf7jYbcKABwRmjjQ
	 NbRywGuJ8zBMndbvxvdwhCWmUvR3EBT0wrJlBCZoWmGVSfqgBykuKukkX4sCG1Cwvu6t6
	 7XvrE5ZqJ3NgFOYKYs8CfT2ZC6kDgSbj0Kx+1QiZbcSYKq/V317udIbp+seY+0XrSsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434095;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VnX8fP8eNpO44ePPw8Jblym3xPrz1RF6BvtETWNtRok=;
	b=sDzThjr+rVF53fvvyGmrb9eLXkeKiIWNjlhKTZ7XDC/ju0/FTVDl9L+DdKYhxDX1oOBu
	 oiC4QfGfTssqnTXb6Z3o04aKi0tyRdzMdwdVbsVulT6ilkAJWkyBpSd0zXI5/JgZ2VAFi
	 2wY4Tl5hsr3pWz1fL+6KjMEdefP+pYrMTmHsREa69nzkO1E/H3okMGvylqhKtcwWfa5xT
	 liQrLxXryJecQeunmqewYKQiDLLq+MQK7W7ILJGEwjpP1vc9ygtWgAR6JWwO6gPKy+kWq
	 vRcg8ft/E29wN3RmMNju0SKCThbvR5n25DprMhLajl7IiHr1gFFPLTOZ+8VTQQ9oH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=GsRiW8Td;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BDD606A320
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 15:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=GsRiW8Td
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=VnX8
	fP8eNpO44ePPw8Jblym3xPrz1RF6BvtETWNtRok=; b=GsRiW8Tdv6iuqfT7rmwT
	6kp/luHohKibWqTSxlM83mXNlppUpU0+fE+smery24vUlVMUhO+LGbfwKF5R5i8X
	1Xuc8vQSKwqwL3iANFFlKBLUP68lJrOLxsoa6A/E7tm30EGXnyd+TyGd0c+OTTgd
	UHMryYvL9Ly9YM71NWPSLLx1lZ8YhD+pm4FUYiGd6Zc+lXK+RG5RqmXbVMal3UjQ
	33KS7YXUF8DiYsagCibOZ4SDWgrPyUG5I3N1KSv0C+STlJXuH21qMrL6ofHMvBr5
	WzcQgFwOCAaW1eLEz8H7iDN4EVDNwofovF8lc6Om31Igz5D7mtqnsYH9GC8+ru5d
	Ug==
Received: (qmail 1089532 invoked from network); 16 Dec 2026 16:14:43 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 16:14:43 +0100
X-UD-Smtp-Session: l3s3148p1@kwUJvMFiSKEujnvj
Date: Wed, 16 Dec 2026 16:14:43 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 2/2] watchdog: renesas_wwdt: add support for R-Car Gen5
 SoCs
Message-ID: <ayKq3ooYw0A-Snla@shikoro>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
 <20261216113109.5510-6-wsa+renesas@sang-engineering.com>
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
	protocol="application/pgp-signature"; boundary="VDT52BirFJgHbPut"
Content-Disposition: inline
In-Reply-To: <20261216113109.5510-6-wsa+renesas@sang-engineering.com>

--VDT52BirFJgHbPut
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> > @@ -115,24 +116,26 @@ static int wwdt_probe(struct platform_device *pde=
v)
> [ ... ]
> > +	num_irqs =3D of_irq_count(dev->of_node);
> > +
> > +	if (num_irqs > 1 && !(val & WDTA0ERM)) {
> > +		ret =3D platform_get_irq_byname(pdev, "error");
>=20
> [Severity: Low]
> Can gating the "error" IRQ on of_irq_count() silently hide missing or
> unparseable interrupts on R-Car Gen3 and Gen4?
>=20
> When firmware clears WDTA0ERM on Gen3/Gen4, wwdt_probe() previously
> failed probe via platform_get_irq_byname() if the "error" IRQ was
> missing or failed to parse.  With the num_irqs > 1 check, of_irq_count()
> returning 0 or 1 skips registering wwdt_error_irq and lets probe succeed.
>=20
> This also ties a named IRQ lookup to a positional DT count and returns 0
> when CONFIG_OF_IRQ is disabled.  Encoding the single-IRQ property in
> renesas_wwdt_ids match data for renesas,rcar-gen5-wwdt would keep strict
> error reporting on Gen3/Gen4 and avoid the of_irq_count() dependency.

It was a weak decision for of_irq_count() and against match_data. Given
the reasons above (especially the first), I will switch to match_data.


--VDT52BirFJgHbPut
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsiqt4ACgkQFA3kzBSg
KbYfexAAqCGJw8AZWs/cICCKZTal7lUOzByPENAOIInjtEwgCPp9n9qC+8HfcY8u
xb7v2sXbfVzO8BUpKQPoKOy1jUL33ErUZKq8UQ1YU7xZJZlOdfe8UW6HUR2x9Pty
28tYSSA/yNSL1sovDWPlTfAs3DsfQ76IASHmmTxLfyPi/tO0dAglvQ9xQ8mZxtne
12ABu1mtGsH5w+tH7PJ7rnybGtSkbIT3ut9iVdQSJgWoRde9q8QAPCmDbT90ysZP
Uke3OHVYJbhh+C4OnwDSOzxHjn6eRz0KrTSBh27271VVGSNzZLE5Q/r3cZe4lfeX
X5nKQh3UqrazwvUlSsUrmbSl+iax6bvgAyKSlTqDqJC6SM9TsWEpB1v1t+9NqW6q
zoSyNf1GzKp1wOqs0m/IS8cVl9ehl7lZIFsJE5oZFQD5TGB1hRcu5RchZoh/i1zz
jG90lHSY2Kqpgl1mlvM5/X9ndS7dsOvUIh8jP40+eyc/cn3QP8zGisiX+Lz7vsDR
5D9iIvbCiLxJxiJRDbBwaTUmQUX2+Ux/5NoRgZA/dsF0Bc+YeEWgdZV799YClg31
T/U9muDZYFnRcLrx1vsIlsF/TaCn6odzd+70iW1Zk5SLu8eHOctCyEJl+PB5C76X
6i3XATVI0W0Wci384ObLUm60fUBOJgPg1Y9c50AHgVP2xR6ceJk=
=FmzK
-----END PGP SIGNATURE-----

--VDT52BirFJgHbPut--
