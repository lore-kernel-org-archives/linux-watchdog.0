Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311886;
	b=DCiPy1xs1aHf5/1zYec82/X2DTXUQTP6mt6iVVws0eHdYXF99Rqd6Ucfl9rLSrefYGa/
	 JlQH/Qgckjf1w8XKI1qQZshkakXm1+p+o8TPi59609dn0aFRqk+wEAGFnovuCODvCJv2Y
	 JirhvJT9MQVq+ti3jfAT7ppSKM+N883+1v9eJWDwOYqyjo6ubR1s9SANuATXvl10alYd8
	 8Eq+wLiXXJTLwB2d+9Dr7gRt3OY4zWgUCefSEgHZE+YhJZHMXN2G9CWgHBNW1yrac+rbw
	 4UjZEuxVJoZcbYIsTsxyXljn/wuf0CZQ7qiuYpCOsqCQvWSUnnlb3aE1vlhKwEMb73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311886;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B2glNYIQzK5+MCHlC7JSzEFmATmlMcZLHFb2vvKCFlM=;
	b=D75vdwLCdyE27RDRP0Ft0v63WR/UgrALBTJWZIUlMSmPzuZp9JBtXnyh6pNny2LR1IpD
	 V0/R6yaWMz8xAJXgm65MxE7L3Wm87/VVkq/EdkLaW4KE3cUaGzV3rP16+g/iD04f6SPaa
	 hXO+0L0f6gJ5ppWIYeWDz+CJBaPauAdhr8vAiGAOQ9FrEVatFJuDI9hcwSssEbix4W21j
	 ErBWsoCY4NSKrfI2lUr1+CwhmWI8vdxSVETxuAT3r1UZqc2QrkctnIwAYLkzSrAGLcxO8
	 aCONFKiieOePwu8BtPbvLLMqXQzxKJg4IEQ4dmQq43u5S/aYy16fT1NtjtZqGnN1lxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMGjbOvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9936606A31D;
	Tue, 15 Dec 2026 05:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMGjbOvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0961F01564;
	Tue, 15 Dec 2026 05:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311886;
	bh=B2glNYIQzK5+MCHlC7JSzEFmATmlMcZLHFb2vvKCFlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JMGjbOvHzznbDXc9zMUxVG+ZFvQpgO3tAAmJL4xCQcym0piwSKmP7tc/VvjJLXAJd
	 LTuAcBhAe1+QJI/ODAswth0r/BoyUjLF2bWUE/0Rw29DdznZYWhTP97x8mLyedAC/Y
	 BwYm/GmW6nRnuAiLgLoQOHnpN3A7YlzGJPxQW2EnIDmdxFwybryTKou8HFyX3KzCKm
	 /Vy20GJTqK0C3k/SJhW4hzQTj8J7pBR6UB/gy7sV0alUsKZFWaQkOu2CGeaoTRS2x2
	 ErTuEMtSR93L+kkBk5Kv7s8UGf9WRMjz81d2NjaXIN3J7DTAu3oMqjXojiwLwFkiLV
	 EIAJYl/P0AsIg==
Date: Tue, 15 Dec 2026 06:18:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Yang <mmyangfl@gmail.com>
Cc: linux-watchdog@vger.kernel.org, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 4/4] MAINTAINERS: Add HiSilicon STB drivers entry
Message-ID: <20261215-outstanding-solemn-foxhound-ffd9e9@quoll>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-5-mmyangfl@gmail.com>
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
In-Reply-To: <20261211223853.1543818-5-mmyangfl@gmail.com>

On Sat, Dec 12, 2026 at 06:38:47AM +0800, David Yang wrote:
> Add a MAINTAINERS entry for the HiSilicon STB platform drivers, covering
> the histb-wdt watchdog driver and the existing histb-rng hardware RNG
> driver.
> 
> Signed-off-by: David Yang <mmyangfl@gmail.com>
> ---
>  MAINTAINERS | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2f49dfb82fa2..65967c098ad2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12188,6 +12188,14 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/mfd/hisilicon,hi6421-spmi-pmic.yaml
>  F:	drivers/mfd/hi6421-spmi-pmic.c
>  
> +HISILICON STB DRIVERS
> +M:	David Yang <mmyangfl@gmail.com>
> +S:	Maintained
> +W:	https://github.com/histb-mainline

Please list the trees only if you actually apply patches and send them
to upstream maintainer.

> +F:	Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
> +F:	drivers/char/hw_random/histb-rng.c
> +F:	drivers/watchdog/histb_wdt.c
> +
>  HISILICON TRUE RANDOM NUMBER GENERATOR V2 SUPPORT
>  M:	Weili Qian <qianweili@huawei.com>
>  S:	Maintained
> -- 
> 2.53.0
> 
