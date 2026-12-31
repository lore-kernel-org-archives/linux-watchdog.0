Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713518;
	b=J2z9c2Jimm+ZxygIkGK/izL2Kuz0Ng4t3WpT8jdNooI96KGteKMd97zLd0E6XcPvAVCM
	 Mt1m48tHjo7Q9CR4IxPu/uUHFXlcqagwqZHjVJg2azYd2civC7vl3t6F7XXcoaho3i4g4
	 zTrxa47QMlJ4no2CHk97nDhq867F/g8cosnPkRifkJGoAY5tie5tmLWYOdsITCnvdA+ng
	 Fnir3JR7TuP0fgxTyvt39lERj2m89zHFDuI7EgbvbjvnjAAlQL2QCpmoY8oLNFl3XxLgn
	 tcDK7BzyrMfrlaAvFT+UrDZmv4wgXuy4zDV2E2+Fw23Lv6vBooA40PoK3O2rUJXf1RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713518;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qknrg20ZWrlKnHU+PUuK4/ELUrGgdgbxUpMULuTqS5A=;
	b=TbIBQjy7Uc2m9zan8zRAe+BL/looK6UWl0+GfLjhqU3PGOMT1LNKM0iyPW7bYYy5wX1G
	 tpZgi+ZbeMgiExKkdXhNkeXCZ9gHelQITHQEPMZwpU8R+HUpym6IE3SW4RMwpSkCmb/AM
	 TbWlQDFfjTB9osQfufKRlNWCszddyd3P1qJHNEzPZ1+oPErmqLGu3xxH1a84/44jmPaOX
	 HsRB8IuiN1HdQW9SPBtVBS8xf3g8rcrp9AqL5UVJdK3iRVKvKO+pb+1SSF6u9BBos2MKm
	 2zj0fwGqpepg3toWSIFH3GAA9Gezc2r3c4hran4qPCvBU6gMmanFheL7h9vkHA0K6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsFAdjOJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C94B606A31F;
	Thu, 31 Dec 2026 10:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsFAdjOJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B405F1F000DA;
	Thu, 31 Dec 2026 10:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713517;
	bh=qknrg20ZWrlKnHU+PUuK4/ELUrGgdgbxUpMULuTqS5A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZsFAdjOJA9LtkchpfI1YeR0RL+Cax1JZQETRKCz24dwMHCLAK77E3fKYULD5NxK+X
	 GJ9XScprlxjfe9Yve5KH8e4iE5R+qJQnR7axSY6NPzDV5Gh6NRu3ZhzEvzCvnasDN1
	 NMG5Fm2jBco3MfSabJDjJycmfaIQmFX7WhVUsKiGQOdqubIj2aCXH1oMNWQLPm0M2Z
	 4cjtbz2C6vKkS/fEGGTn78+oeOJi7+vBSqBCemY66sD3a7NUoQhN9SNLaMOYWe6Rev
	 zPOlF+K9uCyo9RoFv4sPXGbTfpZPGsiZGXAqsO470ZFpMc9M7Rhjx4NYlZzg6Y83X2
	 nOKe7ued9i3iA==
Date: Thu, 31 Dec 2026 11:38:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Lee Jones <lee@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Manuel Stocker <mensi@mensi.ch>, Bevan Weiss <bevan.weiss@gmail.com>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Jonas Jelonek <jelonek.jonas@gmail.com>, mfd@lists.linux.dev, 
	linux-watchdog@vger.kernel.org, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: vendor-prefixes: Add Hasivo
Message-ID: <20261231-famous-fictional-rhino-6d0eb3@quoll>
References: <20261230200308.1903379-1-github@szelinsky.de>
 <20261230200308.1903379-2-github@szelinsky.de>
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
In-Reply-To: <20261230200308.1903379-2-github@szelinsky.de>

On Wed, Dec 30, 2026 at 09:03:04PM +0100, Carlo Szelinsky wrote:
> Hasivo makes managed Ethernet switches, many of them with a Realtek
> RTL930x or RTL931x SoC. Add a prefix for its devices.
> 
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> index 3dbc42c2ade9..4726e348c852 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -742,6 +742,8 @@ patternProperties:
>      description: Haoyu Microelectronic Co. Ltd.
>    "^hardkernel,.*":
>      description: Hardkernel Co., Ltd
> +  "^hasivo,.*":
> +    description: Hasivo

It seems there are multiple Hasivo entities, so which one is this? Also
multiple domains like u-hasivo.com, hasivo.com etc...

Best regards,
Krzysztof

