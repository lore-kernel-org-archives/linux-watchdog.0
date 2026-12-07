Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634459;
	b=4qxdQLfm9ZU5wcm+ZpFUihiow2G40U5Pis1DOk+WV2GaMAYXqlCqM/dwNGTn5GoW1FPe
	 3ZwIknN99vB9FUNJxgCp3EvAG4MZ6zlDlN0lMgYoer7WmZu/wQdcd2oHKBasEk+jT4lrn
	 huQbOqv3fVSxVNPzmWoW7s8pswimOQ+Qvkigk8SqTtMRo2st54GFI+gcoG48qNk8p8waL
	 4FYCba1SVoCJvQdTcdwApWoRBlr9X/gvtJiJZj4FvwubBbHW3VfjWcpqgKaaxWCpA7ksH
	 p9ijC5rUVEuK9SpTgo+57YvwXYNaLVuCHLFUcb4YGlJvEgQQwUr/ioDxya7Re3lTrUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634459;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wnJnoYk9nhUeRtugTe6VKR/dKTOdnKiOjXOWBdRtQ8A=;
	b=tRvBovbL4KQefmw20Ms+ZoYbQ3EPeO0nRjn6tZ0YR7VzyYT77fwiBtNe/eih0lIQUrem
	 cL1U+nxypM9uHrtFCxQV5UHHFgmHfwxe3+SA95waWxXf2cmSvGz+nULiiEGZRRnizmgDn
	 /Set8vbI6e+40posSivl37RphGhOi5ttuNE76c1he1B07B8R+ztV5muaANFxpPVfy+JUz
	 CHUt27heaXOO2ls2FPAHFcKA/Q+raI+PhghYx31kMcVOoaVLTOA3eT+10Bvo9vLUFRa1N
	 dxy1oQe4lwBHMy7seLdnvw1b24CItpJDrPumnXSq3zrP46CtQtu+3znZdwjo4ZPHtzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=QQpy8w7I;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF579606A31D
	for <linux-watchdog@vger.kernel.org>; Mon,  7 Dec 2026 09:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF579606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=QQpy8w7I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=wnJn
	oYk9nhUeRtugTe6VKR/dKTOdnKiOjXOWBdRtQ8A=; b=QQpy8w7Ifv7dxsWC7MC+
	Dl415iY8FieW+GUgiILyQAf7iumRYH55QpkN8Fi5cXux3lG43xBY8DfCG7Dzc1Iq
	LfWzrcYO4xgs5SEaVCUevKkRpY+2TUIsAJQ0Gtvv3kiwLfPVA6YSjDrGQY6rTSRV
	SlXIXcQSC14EpcIvBzNrDXEZNl1BPHSCMrKl92Nncey+HG7V97+6aTHcRCCdyD5l
	SrNYxfdN70IogiLsFenXqRRhrqFQI5vsuZ1RPs7amYJxAnETWcsOqVFRZTEU1sbV
	Wvvg8BcxEDa/GvitiRjFT/Q4adrLs7VJXqX1MH1pqDBMuExnIBQcN4oahoW/AsPS
	Rw==
Received: (qmail 1818909 invoked from network); 7 Dec 2026 10:07:28 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 7 Dec 2026 10:07:28 +0100
X-UD-Smtp-Session: l3s3148p1@V08MjgdiiMEujns0
Date: Mon, 7 Dec 2026 10:07:27 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 2/2] watchdog: renesas: add support for R-Car Gen5 SoCs
Message-ID: <axZ3S2gLf3DTj5DL@shikoro>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-6-wsa+renesas@sang-engineering.com>
 <sashiko-outbox-249409@kernel.org>
 <af2409ec-9b9e-4a32-8c3c-f3e7946ac869@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="vVjMHabSQZl24Kpn"
Content-Disposition: inline
In-Reply-To: <af2409ec-9b9e-4a32-8c3c-f3e7946ac869@roeck-us.net>

--vVjMHabSQZl24Kpn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> WARNING: Missing commit description - Add an appropriate one

I disabled this warning in my checkpatch.conf but I will add a commit
msg like the one Sashiko pointed out. I don't mind but I do think it
doesn't add value.


--vVjMHabSQZl24Kpn
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsWd0sACgkQFA3kzBSg
KbZ+/hAAiNSeRjkVpPZhILp0rw4oBEflh4qarux9/hHBEHocbuHWbfAF3rJ1eOYJ
KZkWAh+Xcn4hXuvgXq5LQJLdBixair9OTUvhO22lKVX/MOCzgeHMaZZi7unZLtQm
2aMjBZYG6WPB0Jt7x188S6s+KjsMTfE+/OYvZArwnRvroyEWAyX7jkHgaFHcZktx
mCpVhDzDZaCBhTIXeQdXmTDScpoCJniWnLxMmOW/zFfVOPBAsVS9srWIvH6+FvJ1
lk0xswJtD/3+EjG7AiELL4ijESw6v1/gCFHhqIpc5pZV2tWt0p8Izj1n8m1XW/Np
+/eXGyM0sEXzRd7iRPUH2ZDkBR8cBf6Zuw5GxmXHC+mEoj1uhrVKYu7ecBpJ+cJ2
0jZFdTAhDBL9SBc77N9VwNM9J04VvxvT3sBrcGjxfr9jRHhWqL9zUD9iCzQTeV9j
m7fbV0O65Md+Hb26ZNTE+Nv4ecK1RZudiow25z0m0FdDYC9V4/lcqCpC6dhWqf+7
Jq0VfCz6qu6T0ccPZzgf8F8wDp9x0gxVCypkDrurJfRE+FJykV88SWdWwb9l8rf0
g3z+h/0NrLLfExGUUPN4bZkgj5eIEuHNDMkSpcaVq6XV1Nr4+SPbiMS4wJi/Dbdq
9ceLpVXVLG5g8d5/xhFq7GscMj6TDm9dkF6X6n9tbSld0IM3+ho=
=1WfL
-----END PGP SIGNATURE-----

--vVjMHabSQZl24Kpn--
