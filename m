Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894181;
	b=kckfTXBqUFfNKW8hgmH2mjAX0JGHZJ1kgcKeBIIThKwmft+WhjjZpVIOM4CDbjTY6UR8
	 Hz9wrt7pl2mJMrBU2xJO4kn3h7riazVtcTDb62XdBj2oxIJH2CgOTY/BVHt+ZevTo4Ace
	 E5dk2EjNSv8KYsyaN2h/hrFphVeX8umZdK6nIP+pSqjOmH7qK4NNFriZBi+ffkVKIe5rc
	 QRWxlCp6uanFVLtBl0sQ6v0lfi0V4VzEdqJE6O1spbq3CpXza3ORmNdJWUd+eFZs35PlU
	 AkiWsvYIciZraX4NLsRF8K4DWtmDwB5qfEXBzlsEaV2HlUk3l4qXQJkC4c+9fvfTExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894181;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Message-ID:To:Cc:
	 Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 X-Debian-User;
	bh=kL10wIXpGOj5A0rYmFh0BMfhNWRb8m9D3THJ1F8Y6T8=;
	b=5RlAJFrUa5Xb4pxTfdgb+x/UWdJd38z01Otk6VdEG4dFG163VwMvaAgl8G/1xALasuAW
	 g5ly8swD5hREx8L2IdpsKXcbh6U8V6qpJeIUy67ihsSAu9hlr7l1/zCzmzoB7dWGi1Etp
	 OpURxtlGA9pwwkKAeE/e+iR22Vyhwqd6LVaKAaunE/KapcAA7MBb0J4YfMT2GLQQiQTH+
	 vtggYJXanS0s6Ld8SyGUFkKPxZMF/Mqori/DBz/3I0/vDdnoAs/xw44gAO1L+yexnvoMw
	 hRKXKcsA+zlnfgLVwR6jTqh8ICawXR0Udn5WL+qJTvSzLQpmTfR5jtrCD0Rp7ZYp9ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Gs1SlSs8;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD9D606A329;
	Thu, 10 Dec 2026 09:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD9D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Gs1SlSs8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:MIME-Version:References:
	In-Reply-To:Subject:Cc:To:Message-ID:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kL10wIXpGOj5A0rYmFh0BMfhNWRb8m9D3THJ1F8Y6T8=; b=Gs1SlSs8N80OWxqSGXQCGv1oJ/
	zhGmxWkKrwDE63InhgvpD6y6Yj//ITWwxkX3zKqkPFV53lS9A4dHLTkiLRiM3z5sn5tNSrfDZ0LBd
	9a9mELlMUozxHpAgKOXSJJoSXbEjgNKfhLwqUluYYLVPTMQfcxHx35ZGjrpWYUrtHFEVFIBGKM+VJ
	lOcBOPyXGejSu0NwuEgTfqo0FmfTUEY4cQ68Nb5nkblp+yXXLw0iGdl+m5w2wvKeAT2tRZZASodqn
	C74WEsBAq+++NQe7LVPkdz1xBhCLQo9ym5A9SfkFeNC13ku/6fIuikZ9L6OwuqkPe4IMsV9aViCR0
	db8WHomw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbaG6-000QZx-2E;
	Thu, 10 Dec 2026 09:16:15 +0000
From: emfox@debian.org
Date: Thu, 10 Dec 2026 17:16:07 +0800
Message-ID: <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
In-Reply-To: <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-3-emfox@debian.org>
 <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
X-Debian-User: emfox

Hi Daniel,

You are right, and the offsets line up exactly: 0x00 loads the counter,
0x10/0x14 are the two halves of the timeout, the block sits at +0x6000 in
both SoCs, and xtal_div2 on msc313e comes out to the same 12 MHz this one
counts at.  So it is the same watchdog rather than a second one.

I should have checked that before writing a new driver.  I had compared
against the reference code for USB and ethernet, found the registers did
not line up there, and then stopped looking for shared blocks instead of
comparing each one -- the watchdog never got compared against msc313e.

I will rewrite it as M7642 support in msc313e_wdt.c, adding the compatible
and a binding entry, and send a v2.

Thanks,
Emfox
