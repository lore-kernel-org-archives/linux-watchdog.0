Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851159;
	b=gdb8Ziynhfh7e1nlg/S+h6uu2fc83OXZ9ABTILQ/rlF9z+gWjcc4VIlMMxLdxQhAzBYL
	 2R/2wS71wBn9Jk3jm8Kes0YvqYC8diD0mbK5IrjAQf7of6rfDZr1E8+bDbOkPInq06NLv
	 9TdeaGiS7/kmPHyTg5+U4HcY3A4TdN7cPenljCxQtlzfEybduHkpJeVQ3IYvKZqPz1dKC
	 CfRAqh8hY84socKsWPTBMk9eer1pKrDBpUIPC5aZ5tkK4JY5jaiUsPCbgQX/rxnLOwU24
	 Jdz/U90TTJYo5FeA+bK5tXoU8jJ4qrGUnoClCa8XUsh92CAOUA8HsqL4RQOWasgsd3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851159;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f5/isFECK4kKMClkdYObIzfQZbRUl0Pfw+YqFOe62jQ=;
	b=oXnO5EFkkiYRydwYn9rQijvDNEGc88VPJufP9os2aE8Ql+P2lLuOpKLzbd+t0fLi7RAx
	 K3k7pbNyQWFCWBc0GaOvVLVo/ojaT9ZteEy1EXDnTqZjdMBam6Z0I1gFZGDNK8Y6cQLD+
	 pRZUtiFT80G3YBFDotHJ+15yqolf9l+YYzVU7Iz9kQrAzgTLpm0sR05zVABvGS3tWWfu5
	 vh0wuJ4yJkRMSDZtGllTACN8HEC5x4+cJUyKZqCJcrFtL4AFgHDm/M3Pb/EXZq46Cgnei
	 Gb9xldz1j9gqszIVIxsJEbc/n3e2GSXgOQmVQOzbQP6mVa0TZ7SzZj1HMy8lp5PnHJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=JevRiPPk;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D252660A3819
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 11:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D252660A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=JevRiPPk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=f5/i
	sFECK4kKMClkdYObIzfQZbRUl0Pfw+YqFOe62jQ=; b=JevRiPPk5vF0F0uxiuSR
	GtYR5wB5qnPCAzPNwC9NMqb8OxuPhl6bSVihP93+Lm9KEKYaexN9A4HiNuDi14VZ
	JiDqr+TQKt3lXeQBhdc5OrUaBLQ74Qn24AFr2YGS3+/ZsLo3OtTIHzVyXAejxPKg
	IFU39No952/p+kfYPMyFwO2lHFVmdQcT0+e9bu01bHgvSrywSiFo0OSmlIQAxNdP
	bwZiKf3xm0cbHfbcepy/fofoqxsm2PpDZwkIFuTamwt6/YsLf58Uk8DeArydVDrW
	Q7LD+aD3Y0hvt+wDxMeKBdHEbrq3mIcYdjQRg5/2mYjo2lqnQVLKmN0wQG67CoBJ
	rg==
Received: (qmail 1369812 invoked from network); 21 Dec 2026 12:05:53 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 21 Dec 2026 12:05:53 +0100
X-UD-Smtp-Session: l3s3148p1@X7lc1yJjwI8ujnsD
Date: Mon, 21 Dec 2026 12:05:53 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <aykIEfjsq6wKMWrC@ninjato>
References: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
 <20261221100423.4268-5-wsa+renesas@sang-engineering.com>
 <aafa0b7c-50be-434d-af9e-17c087ac6605@app.fastmail.com>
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
	protocol="application/pgp-signature"; boundary="oWaLODFn9UBUjElm"
Content-Disposition: inline
In-Reply-To: <aafa0b7c-50be-434d-af9e-17c087ac6605@app.fastmail.com>

--oWaLODFn9UBUjElm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> > Change since v3:
> > * add reset-else branch for older SoCs (Conor)
>=20
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> (let's hope my tag can stick this time ;-)

I considered the changes non-trivial, so I didn't pick it. Might have
been a gray area. Thanks again!


--oWaLODFn9UBUjElm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmspCBEACgkQFA3kzBSg
KbYB/g/8DulAw1gDEoKNjOaoH01IjkBhFTzCiMnjaJ476ASh3RObJF2I/1Qr4/4j
zsUrlWM3x0dLCPx13iRDmWTZZXU/vvYTkgrKFY4ega1aCJicU+6msKGCC0cP/pav
IPRKuW/cIrzx8vqa31VC/JelOhNsouL3zhNi50rkgicDpLk+BKSr/RpT6jFJEOA5
Zm7LRRNzmjNeq0OGTcFEZuQgpmZAmXrhchRsIv2oQWrL2bHu9BKCIi+Sk640jzGm
e6xI38jU+DTEh4/FzsinRA1rVrqLUs0jerakqdVjc3/enuybsSyNNuFXtBjvhW6f
igVrVtt80N3o5++xW/npuk9lQR/vVhAmPGY4TvpXkzHZ+fmqVW+eTRdWZqzIP5O6
h0qu2EtXwUmHBS3dpQ/RbsLnayvo2rm4vniTNUiG+0ELz0Fdg0yxbabnpTefsqST
QpAbF7mgB7znprTji/hb55hTpzkQ1F0oxm5CRLcbtIkhT8lEZrRLsn6GZ+SW7BiM
pmHB+jqFf6WaWqLPL3Vdkc/Ez/NZM1vEppkTe8zSBfwIej6XNoG1EL75pCtIALHf
zU5ZkwJhPxQb9pfLmiUXpJdWY7dHIowmUsDAyd9qgY9MLJAuNq7DGXroh0im3UpK
TjOqpOc459JQmSsNQKV7nMMP8IxAI5DW7l7Y6YvS3e42LVJTa2g=
=x5L0
-----END PGP SIGNATURE-----

--oWaLODFn9UBUjElm--
