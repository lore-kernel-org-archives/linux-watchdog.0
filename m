Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680109;
	b=zmC9x9UNuzl40kqpvdmv1ugzC6wJWW7MFxb+N/J5hbTH2jkTtMEr/DaHsdjAelR2Mblh
	 rPn+M8XKLO2rZSDHwZGpnswp640IF6F5FGtw1mfSxOrLyrOXdd3vduTVPUCYIADvJG3ub
	 63QpFfrGX2BKBdBIP+cx8NhcjYrMOLqVVYq5opfr4ykq9yQAd32DYnZUt9nrBibEDO6ZX
	 tCyVMe+wEXMi4sQjvjmmW0JF3Q7TVF30WpYyxjfHkiwj2j6c+LLNmI/WFqQ1xRBggfeXq
	 olkAQk/lsW+1kb7+B6CGWp/KY1PoxL8Nmp2cTXiq1gbpVNtdSycwHdJIpdZmdkC9VZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680109;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=++NGpcxpQJYxUXo3PBuLOW6JsSBfQlslzQ0qRmthrpg=;
	b=rjrGRTZ7v0DL5dzMkjN64jytV/KPjejy5Il8/fcb37LqBfzXU+hL6SIUVj4W1v/+sbTu
	 Jog2d6qQbQ90Ivx5q+uk6qAQCaNV8VfTEC3AnRuLPO/c/mkUPZVymC3VmHLOxUOcDnCI5
	 /xbOQSlV0ef6hf1bZr9WctXf2xgB0Iu3VmCLpkMiat3LtvKYqc+fc66LQg2hlddfIhXJz
	 PpXXO32RCQY9V+4FYT53nBm8F8uctV9dW6PEEjgXDa53oPW3l25EVIriqN3HaN0uvFtTk
	 M9Tqmj9+S7+mvw/WRtdqp7I4N/bGT37KuLIBD6RwYi82g+HEVq+caG6Z8J56cDFBo5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=i17xsVep;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F764606A32D
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 21:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F764606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=i17xsVep
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=++NG
	pcxpQJYxUXo3PBuLOW6JsSBfQlslzQ0qRmthrpg=; b=i17xsVepZqK0nKBwZiuc
	a4EHYZuCLRh7SP34dNVVc/b3vIY5sJiTh5Vw/ROjJRs4EAcyYhRKZnn2ggOB8Z+J
	fsp7iCkaLNUKi9rZ5oDUj+yXHjYQcmYUg1BbtztDM2RMIQftY7B5vFiIZFENSkHZ
	4BJeD/hDalbP0jo1oeXm2neRODqd98+9xrMW7q/cbR3UHqEQLNeDKIWSR62FS3sL
	QF0XQHU9MaM1a4tDuB5fnhWmxd35nR6bhKIdfSa3v21NQ3xTX1VCzX5dXK0LF2hc
	xUrvpZ5/jOEDptRg1R89wjLK4XjmaGwdgnILv7pszvi4Yo7V504SMrBvNakSLmoU
	sw==
Received: (qmail 2035754 invoked from network); 7 Dec 2026 22:48:23 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 22:48:23 +0100
X-UD-Smtp-Session: l3s3148p1@nUFQLxJiwocujns0
Date: Mon, 7 Dec 2026 22:48:22 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <axcppgdTG2jMV-TD@shikoro>
References: <20261207091127.6862-4-wsa+renesas@sang-engineering.com>
 <20261207091127.6862-5-wsa+renesas@sang-engineering.com>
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
	protocol="application/pgp-signature"; boundary="q8jZcchMX3vNUk1e"
Content-Disposition: inline
In-Reply-To: <20261207091127.6862-5-wsa+renesas@sang-engineering.com>

--q8jZcchMX3vNUk1e
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 10:11:28AM +0100, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family.
>=20
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Please do not apply yet. I had a misunderstanding and Geert and I are
still discussing if we need to add a second reset here.


--q8jZcchMX3vNUk1e
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsXKaYACgkQFA3kzBSg
KbY0qw//QKV/AteYl22sgU+Oj1o+3f9d7Qzn7XGHCorilbcO0FNNYaVC0hkVI7CU
ZcbwPRoi23gAcMQCibsYRAWCeykzN2nOyh/J/KACbVTvc1ovai2XRkzo6f3aemQM
UJ+LmHzzQp3bMaReP8QOghGAwiY+hZsj5Bo4YXAAPxWtwWJJu79CtshOAbtvC9yg
fcfoPMP4vAZ1aHidpb97ffbrGgMr1+TK11IohWzrPhc2JAg4sVxaul4VTM9etY69
TLwqtAqS/duQRS6vti1BwWw6GDqimXOBEyFJMvF4weeA7GTNdBFQhz7Otaz8XMzK
jumMyMYJ51laDENjrhhBRwctDQUwsX8KXoTL9Mm48vo44n8jKoSBjpjp9o5k0aN1
3axou0hFQ7bmjlVBi0mPSmmiMau3SOp+2iHZcMtCAstr6Q1J6mYrAHw9+A6RktaK
2nziluOSyznWYbUVc8xqa0txTGP1CWfx0WFtGJv/kJugdc1FFF1e7iIcSJy0uwJi
h8KiR8+/WW3QQc2v1hV3f/HZ/9Un/DRaPFKYV9wMkCO8rBBwiSGn7uRqSoHzaehU
0bgrKkXdgQ6HA98ODnXs9unDH5mfTCpco1mXKUgDD3evp3gPZSY4ujp1QBRvKFLn
l+F/xxA9kxZXTvoQdJUCHKzWstpm22nSRIhDbMdwO0JSVfra+L8=
=n36H
-----END PGP SIGNATURE-----

--q8jZcchMX3vNUk1e--
