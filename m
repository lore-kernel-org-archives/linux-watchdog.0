Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655200;
	b=FR4t7D+EH8Nf8VOIZNyoL1CCt7VZ/HpN/HNYVQnUwqxQQArVSfIZFh5VXW822GyEaiII
	 exlI4br1fw5WNseOgg6QpGQcArhzIhq3x8+IH/38I+TUhYMvV2xmKCXXhDadGHtec3BZd
	 HPUSuOSC2rWpZom8VNNdkwzBe2BqjPuDQpMp5aWZ3ZxfHFDdxojMNH2l7yLZj43k3iZRm
	 t5ejSuKAjEvjP9u1DvlS0htyozN1d5zOt/kFOruBOWTKfckhapLi1m+61JyfhBXQY05iL
	 U5tDOnjAHkEhUCaK1bDarqNVmm3s98Kw/fFTA7mh5zMnD9E7VsJJmye5uEc6SAb3T/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qSdibyNK0Iip5cDa7X2t03qk79Ku6FHci9zQXkLRARk=;
	b=RILBfDN41z+gmCop8mj3IA0BVODnV96pF88nK3uzlIoW7Jf0YqRxoJOXp04IqE9ZKD43
	 Zb+4oKGDX/uS2It5lwQHKu7u6mq0/B8kNSF8JdA/AmlhiJYuO9QzohsRBPWzY5owv/Kry
	 HcMdhKOqhYKBhmHGklFMdi6eWWW8qw6mXPiDiTILhT/qJFkqAUHgcSELiBw2/exDxM86L
	 Wdm1HIyxFoRshXKjRSji833MIYaSWa/nUqAwfkGsGIJgFX7ViAy2cb21j0BgNx07ElBLs
	 wlhOsEdiKF1Rxpec0fG3LoPuVFu8XHUn8B/v2NxJiI6Gy7Gl/cayJMFlQDFNRWNa7iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIJ8hvpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BE4606A31D;
	Mon,  7 Dec 2026 14:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIJ8hvpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC0C1F00936;
	Mon,  7 Dec 2026 14:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655199;
	bh=qSdibyNK0Iip5cDa7X2t03qk79Ku6FHci9zQXkLRARk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HIJ8hvpVd+8YCuWJxMxX8yuMeae4nDdb3fPD/6K48Zj9kcnZ7tEe1arkxJ3AbaZzm
	 L4kxZxoBnu0/DhAQPLmvANw2CnI1EGGnArD2t8WKH7bwBYlWP85SsrVl7Bm04JaAPt
	 xfSZFhv/v/lXrTydWMwRZOP5aEHxRmLAiLj/XqI4VYjZ39LZ/HnEybTPc7mMkSxQc3
	 j5KD0TSywcQ91CXz3zMKzScK2SUkTlgBZSgHNrnkl6i10zt0tcgAKTFAS3zZlJjxrp
	 fQ+Gq8FYbWpENvowjy3/kZ2mC0CQrcoj/NvP4OdzH3vjS59UocRCkSdcSESVymU0KU
	 Hdl/cQmK+uDnw==
Date: Mon, 7 Dec 2026 08:53:16 -0600
From: Rob Herring <robh@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/4] dt-bindings: watchdog: hisilicon,histb-wdt: Add
 HiSilicon STB watchdog
Message-ID: <20261207145316.GA4042281-robh@kernel.org>
References: <20261124012755.328774-1-mmyangfl@gmail.com>
 <20261124012755.328774-2-mmyangfl@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124012755.328774-2-mmyangfl@gmail.com>

On Tue, Nov 24, 2026 at 09:27:35AM +0800, David Yang wrote:
> Add Device Tree binding schema for the watchdog controller found on
> HiSilicon STB SoCs.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  .../watchdog/hisilicon,histb-wdt.yaml         | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml
> 
> diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml
> new file mode 100644
> index 000000000000..427225c9aa46
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/watchdog/hisilicon,histb-wdt.yaml
> @@ -0,0 +1,56 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/watchdog/hisilicon,histb-wdt.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HiSilicon STB SoC Watchdog
> +
> +maintainers:
> +  - David Yang <mmyangfl@gmail.com>
> +
> +description:
> +  HiSilicon STB SoCs (Hi3716, Hi3796, Hi3798, etc.) integrate a watchdog device,

I think only Hi3798 is supported upstream, so drop the others. They can 
be added if/when compatible strings for them are added.

> +  which triggers an interrupt after a configurable time period. If that
> +  interrupt has not been serviced when the next interrupt would be triggered,
> +  the reset signal is asserted.
> +
> +allOf:
> +  - $ref: watchdog.yaml#
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - hisilicon,hi3798cv200-wdt
> +      - const: hisilicon,histb-wdt

Drop the 2nd compatible. I doubt we're going to see more chips here 
given this one barely sees any activity and isn't really maintained. 
Plus, "generic" fallbacks are not best practice regardless 

Rob
