Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590288;
	b=rt+d1508Sou4/16VjQWV8AjSycfV9IJLoDyKV0BbRx+U9jAcn+LcFF979TIrmDopiz1F
	 wWEOgjjwHEdOftlLABnrnQVbAzpaDNv+GZhvenJWb5n1c8JstHhcgOJbVCUn+Uwivxd4h
	 86ri3vaW+AOn3pxERHeMMcOhuDseJX7J57qhh912N5aFQJWcvTbXEtFLP0c1TSO/rQIq3
	 e5muV7ECTUaQ6DcydhnlnvpVnhCmls5fvdWEb5Xlqkuf46M/a2aMshTpGwJGQ93FlOVBp
	 84Z/fq2x5kKtTv+4PSYg1B/TRrOwmX7bgp18Sz4iwdn7TAA8Qv2zVXtH/rc/fMWTTuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590288;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jod2tLSSr65wLsV8DDqEi9ZraGeSZ3QSXyBDP33MK5o=;
	b=dTZ1nLHHFVmfCxW14VqundwMcqqcyu81lM/MzZCQHrso0VO7h3dzjm4XhUsGhwtz33sb
	 6Q02FhlmwNDIHDTjJ29gxTsKJ/oGpTMaDfhmPJXf2oeeqmUhl+V7kiFadGZT97Wq7g6ug
	 /+UGd0pgPAeFTGiJdIKLYVYPM6GZC8mNrZpkFSOot/IoejMIOR+kCTwWIS1qY/uhveaUV
	 AFPe0CZfB3Ko5LQxguCWj7lhqVyuh7AKSrAnm138whgyJjA6R6933U5H3nKcf8HOItJq5
	 xXdzdvimqUIPxO+cFTk+ofjlD67Gct90WcedxtbQyWXBAahkUDRqSRRQdWVJfe516Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PXWdnzif;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7D4606A32F
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 10:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PXWdnzif
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797590284; x=1797849484;
	bh=jod2tLSSr65wLsV8DDqEi9ZraGeSZ3QSXyBDP33MK5o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=PXWdnzif3uTt1GamPLA9fC3559ehctZ4WtQBdaUxSSN425jNNizLJz42MpIRKRqgh
	 EP2xiRq1t6wEYiUoKirPMWAP+SLHJz7KJU/Q2f2zbJUoIJDsPUTa2lA59xeO5wtcop
	 rxjNdDRqOyqLZfIc7Q0x8q96jClByk9/5gJpMwnXcN2qxMR15K7bnjskIRbZaJVkS/
	 fwIdGgJF/5Sxk3JasNRAJ1YB3mWxX5sRg05cKjiX3bUatmZlsgI1BTTdX0vE5J7BGB
	 dTBf+3B49oTODVfs+Xoom1LD+TcIN11sO+c3PbYyosEF30woVmNpiIUum7+M31nf/8
	 5ysVDvPiR27UA==
Date: Fri, 18 Dec 2026 10:37:04 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] watchdog: mtk_wdt: Add MT6983
Message-ID: <prH-OPhVdkP3J7r_XvOyQckSNgzO3SL-VOrLr_eELX0zKjyPGtTwICmJOI2BOCogYNrin9FIhk0DtjNTPgnxSMxMoGlUx6xNhxjvkafPSq4=@protonmail.com>
In-Reply-To: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 525da747dd04234f9080e376a7b69a9a7f0deee1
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
Content-Transfer-Encoding: quoted-printable

On Sunday, December 13th, 2026 at 6:50 PM, Venkat Yadlapati via B4 Relay <d=
evnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> Add the watchdog of the MediaTek MT6983 (Dimensity 9000), as found on
> the OnePlus Pad. v1 only added a compatible with the MT6589 fallback,
> but the TOPRGU reset layout of the MT6983 isn't known to match the
> MT6589 one, so it is now a standalone compatible like the MT6895 one,
> with a driver match and no reset controller.
>=20
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

The series is

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
