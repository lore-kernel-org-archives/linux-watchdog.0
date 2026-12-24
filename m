Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109665;
	b=fqYTUNdvwrT5RmKiJJuF5+Ts6KzcimOkDaVqAy17S5g1q+lw4i3TnGQCjQC/Ou8mNBMc
	 gyQnUnv4TbDpGXWdAnhP9FD74r+s2VxbUi2gtm7kY9KImDj1bfeHijLz7d6LkT3wwA9/R
	 bCfCZEyojZ7W/Qhnj+gI43fu/E17JyDIPotrseUQcjbP+SsBaQTJ2N6ib+PF/IvwB/hNr
	 VMVZfGr0hQPsecM1KaghGWTX8DDnFOY2oKHO7YI9LIxUDMFEBs8BL08mPziqpdbdeMI8k
	 jxtA50c9gE4yS0XEaD+eakiQWtoUXjtfUbxde7GLNi5I/3MOPYYL2A31pKeh3q/OeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jiXuY3ay8XIw8kl5cZGdJuc/VpL5nnOvqvTDYYuDYoU=;
	b=wTne3Xs+enErN5rr4PiP5kD2zC5AO4oZvDvzOG5eH2db2sjsoq2WFk9NX014XMPo/soN
	 gTPTA7gQTMDINR1yV3ZneZFau/4sHC8yfs+gUPA76rTorZNVR1ramtdzu0WoczfZJ4ixN
	 qY+RX5zrPeLuutK3hjRaDnRRy1iuIYzaoLutne63vBQCXwDYY8OclcY0kNIddYkObhg6H
	 4F3Flpc0vUG2AMsA5XJYgrRDOz99A21atEt+W2YbpZ1HDX1iMrl9MgtcGgDvvKi7QIwoL
	 V3kOYRQh+b8WGubAllmEVGWIL3pOfhBMo8QipUx6OjI/W7xdFKucw46lARhQ03lhNLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzh8VUI0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE34606A31A;
	Thu, 24 Dec 2026 10:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzh8VUI0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2760F1F000D9;
	Thu, 24 Dec 2026 10:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109665;
	bh=jiXuY3ay8XIw8kl5cZGdJuc/VpL5nnOvqvTDYYuDYoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gzh8VUI0nOQK16lPe2f+XOFP7r8oqyag7Ito0wMcxnz69/HlHri8fNy9u/Jp3RiUf
	 QvSLONzuncKGfB/kg4CMlN0DHF+KxrVDoiuG2y4eWnTdLwAVcwZAJVpOu2XP+MkAcU
	 omdFktV/oYQlNvu6Qvj5xxzDc/IQTzpvHAiOEum8KDnBGvEaEex2oSjYZ8jrwRyy+H
	 syGDPjgLPthdneKzmu0WEHAp99N7+n5gemcwHxJegeIbvpuxIORC/JAkjQfhmVxebF
	 oHvx6nlBda76+oFGU+0A5VMzhPW6kJaGxwFrwDVHec9WkXzrvaX0wANCuC5QL5n2jC
	 Xq+wPhol30Z/A==
Date: Thu, 24 Dec 2026 11:54:21 +0100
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
Message-ID: <20261224-striped-futuristic-ocelot-cfb620@quoll>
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

This is so not true... at least according to above commit, which clearly
states they are compatible.

Best regards,
Krzysztof

