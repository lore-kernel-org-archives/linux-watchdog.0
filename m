Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109521;
	b=SLrMkLf1TUmzT62NZgZgjPQy7x9bqGLslAetSsAHSgmRO311WzfgvauVFxcPNX8Tg5r7
	 fY1Ln1epr7t8a/PISU5pyn1iTMkOVjtCErpViNwbUZCX/6Vt6rJF+XBuC2GxZwTGzLkNC
	 GM9HYGQC8BT65lMnbS5n9Ft92/qaaPTr4IoN7HTE5UdpL/lRnaviAjIZAxthDKarRyBP6
	 +HMRMRGTjAtXOdPWy+/Tgwi+HlYdG7EKezkIkLo1imzGxZtJ5LsqVz3+qNAls5EJDEtFR
	 moabAMiXCh5niDOZ7UcGZEMCckDnYM6Di+7KgELRFZ6TkZmj62xpp4t8eD5hiA0DnCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109521;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9reJyBvkpVfz/n7M6B0EZWnddnm4VtmWzW04cze+quY=;
	b=PMAvGEojdlJnvUWwu8/qUcWorkvL1Pv7/yAYgC/OO0NFtoQ5svXWv+aZudU/Ct6q52pk
	 Q9txjfWDwfRvhX34aj+A2MbyZmNdC3bEH4Ga14xCDKMrcZYFrmbv2AoYK+PNS7Tw+ZjtA
	 nF7VZbkJzSLBxgHs7sBNJuJ6aMsThToRd7aFhWPabErWrkeb4gJnioLJpxObu/wLCtWEg
	 AKSNEVtPb9+P8atTERjngJbM+FWrRdjXZnN/SV6uVpaeaRJHFwIxR5O/yemROntn2zRDP
	 MYUAeP3WyHdskDgUgWWw0VE4eAX9cmX6bdmc6o8xUGKiIXE5zak93ggtjvtM/LZ3kFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by0hiqrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909D0606A327;
	Thu, 24 Dec 2026 10:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by0hiqrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782EA1F000DC;
	Thu, 24 Dec 2026 10:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109521;
	bh=9reJyBvkpVfz/n7M6B0EZWnddnm4VtmWzW04cze+quY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=by0hiqrVjzXPtXVCfDgrcl24FKknDq6FWtl6CrwKKo2ZD5Zbel3sICggodX4AtvsE
	 rKZqAD9zhfuPHdabcSj/PwTTr7phlrGwnHZc2mNdUicyY12JKI7EVZqV1AEUcLS0O4
	 wuCn76fM1kbKHw8JoHQSnCmYwLz/ON7iVp6CuArADi9E/cR32bJM+EPh5+CpWtQz8h
	 G0YKOGh7simAVARHq1Xm6t4FQa3mw4AlJf5/EayLpcAc6TAKeuhqkYO248X5/yp0KC
	 BL74tK832iiu3+Gz1NXAET7m3cmOtkiJ3TX31TEzMjkJrma6NsHq61C28v1DRihNZ5
	 vYLSK17krtj2g==
Date: Thu, 24 Dec 2026 11:51:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ryder Lee <ryder.lee@mediatek.com>, 
	Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629
 compatible
Message-ID: <20261224-certain-parrot-of-courage-aa7eef@quoll>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
 <20261223095529.953352-2-akkun11.open@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>

On Wed, Dec 23, 2026 at 06:55:28PM +0900, Akari Tsuyukusa wrote:
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.

There is some mess around this, multiple conflicting patches from more
than one person.


Best regards,
Krzysztof

