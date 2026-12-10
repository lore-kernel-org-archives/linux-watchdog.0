Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927010;
	b=EOex6/QyXeKTtX++ltKKA/IcKvKzqGPEVQpGEfCpJIHxZn4dUUKU4rJhRPtGmpH8gkmN
	 QKh1diXMgLMRr2yWY+qrCLq26i10H4Snv22oYkvsTGcJaxxJ4lLZITcH44TBaanx9ES47
	 BHVFp7bRsQqMgIsTdRpk6AWWwbSaT2ak+x7ChWs18KwRq7Q1jCdZ1tWjndb4E036NrSx+
	 pTX9VRo1ADON1/SZdkyFNTGGzd3uF76+ZXgitHme6rdbGyuYb5FZ3U24y242OvXd7LWz/
	 yZN+bM/s7r4989X54b8MgS1WInGPIEzuLJPsodu/4Ch3tA8rXGR4bFCDEi8ADaNMnnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927010;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=CAavBnzAtKU5OSnSFNuONc2VOy4RrwhxZn7jbHV+rCo=;
	b=XyMHfPxY1WxqQ51o+nhPbhQeZXOIQYhkKWA9muhCJqlEIs09/eoiQTcWB3Zlr6127NHh
	 f0KJZ0N+/GKu7HguO34ZyNzKyzcXijbukHxMtZQM/CHEOikcXkr0vPkqoOhrnG+SuyXUP
	 5WOIo6vEiTyEUkCCPfPpc0fIl7Onf9HpKsPqFKvvCHMaCnRecgJ215bd6Dp89mAkM0Y3V
	 FJqc7ZEAolpJ2vHHB44/CIGBwLXgMRVJNRRa+bfb3eW9PsSwHbj84/3L6bcMS97daaXlh
	 dBxdRwhFeja94voToNg9QOzXxiIM6vAC4zd6xzI4bcpluLMITcw93a2f0mg5vuJHMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OM+fEzN1;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BD7606A329
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 18:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BD7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OM+fEzN1
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id beEWxu3iROOJnbinbxVW68; Thu, 10 Dec 2026 18:23:23 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id binaxFZtDl0cZbinbxG0DF; Thu, 10 Dec 2026 18:23:23 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1aee1b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=xNf9USuDAAAA:8
 a=X-OC85guS-hPKEjU9sgA:9 a=CjuIK1q_8ugA:10 a=O8hF6Hzn-FEA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=CAavBnzAtKU5OSnSFNuONc2VOy4RrwhxZn7jbHV+rCo=; b=OM+fEzN1K8cEKrOZvUQ3aso6IN
	wlBjDCPx4QLxtAweTmx7O5vjxd7sQb3fDW3tCmqQIq24Eey+AS5SO+cdo7GWmnDApanEPHhNy8Zrt
	WJjnzY+viW6Yd59p/ij1ePWwQ6Q2+moFFlMXgdwBfBE9HwFf35eUJHWCQQfFxpPNtHZejZNGTMpjn
	5Pbcxw5btpEH5Ya+KLs/38oJ1vgsf1sMc0JZWL/kzUNNFKHOeMm90rIvpERPfInmIGvtSfuhWbbPC
	aCfRujAmhrbkfXY39IKLkbswGdjXqS6yETj0T44pkFZK36q1s6mwN/DFRB1sJEpgcecymHJND1Jlo
	LhEW5Zeg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56218 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbina-000000005xk-1ybf;
	Thu, 10 Dec 2026 23:53:22 +0530
Date: Thu, 10 Dec 2026 10:23:21 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: msc313e: add support for the M7642
Message-ID: <44e441d8-1104-44a7-be7f-b6eedf354bbd@roeck-us.net>
References: <20261210115236.7-1-emfox@debian.org>
 <20261210115236.7-3-emfox@debian.org>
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
In-Reply-To: <20261210115236.7-3-emfox@debian.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbina-000000005xk-1ybf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56218
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCeCwdB1A+agQhCQDpO8zT5P3vVBLSpXuNjb+olxQz4uLds20vpmW8NVUISYz14Jh93Y0SkENPH6l7Qt3XGy0tK9GW6jp/gpT6jusH5iFF8EnLwRhJsh
 LM4gS/2qplKVsHXTchGUQDWE2SEmF3Di6MpCm/QrxFHNbTOHqG1M1JHPpCrKzvHWSUXkTEv3TKNLLNq2punYHusE6MQzrxmklrffAZbS1k5xyrXnjsw8Avjd

On Thu, Dec 10, 2026 at 07:52:36PM +0800, Emfox Zhou wrote:
> The watchdog on the M7642 (MediaTek MT9652) is the same block as the one
> on the MSC313e: 0x00 loads the counter, 0x10 and 0x14 are the two halves
> of the timeout, both sit at +0x6000 in their SoC, and xtal_div2 on the
> MSC313e works out to the same 12 MHz this one counts at.
> 
Functional details are irrelevant for the patch description.

> So add the compatible rather than a second driver, and while here:

This is not appropriate as part of the description. This should be after "---"
as part of the change log.

> 
>  - allow ARCH_MSTAR as well as ARCH_MSTARV7, which is 32-bit only, so the
>    driver can be built for the arm64 M7642 at all;
>  - add the nowayout parameter the v1 driver had, since the driver declares
>    WDIOF_MAGICCLOSE and a board that wants the watchdog to actually
>    protect an unattended device had no way to ask for that;
>  - stop the identity and the module description naming a single SoC,
>    since one driver now serves two MStar parts.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  drivers/watchdog/Kconfig       |  2 +-
>  drivers/watchdog/msc313e_wdt.c | 11 +++++++++--
>  2 files changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
> index 9123f72b2fae..c56bba8d8329 100644
> --- a/drivers/watchdog/Kconfig
> +++ b/drivers/watchdog/Kconfig
> @@ -1150,7 +1150,7 @@ config VISCONTI_WATCHDOG
>  
>  config MSC313E_WATCHDOG
>  	tristate "MStar MSC313e watchdog"
> -	depends on ARCH_MSTARV7 || COMPILE_TEST
> +	depends on ARCH_MSTARV7 || ARCH_MSTAR || COMPILE_TEST

Adding a dependency on a non-existing config option is a no-go.
This will have to wait until after ARCH_MSTAR is actuially supported
in the kernel.

>  	select WATCHDOG_CORE
>  	help
>  	  Say Y here to include support for the Watchdog timer embedded
> diff --git a/drivers/watchdog/msc313e_wdt.c b/drivers/watchdog/msc313e_wdt.c
> index a88825a17034..053ba896af9f 100644
> --- a/drivers/watchdog/msc313e_wdt.c
> +++ b/drivers/watchdog/msc313e_wdt.c
> @@ -100,8 +100,13 @@ static int msc313e_wdt_settimeout(struct watchdog_device *wdev, unsigned int new
>  	return 0;
>  }
>  
> +static bool nowayout = WATCHDOG_NOWAYOUT;
> +module_param(nowayout, bool, 0);
> +MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (default="
> +		 __MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
> +

Unrelated change. This needs to be a separate patch.

>  static const struct watchdog_info msc313e_wdt_ident = {
> -	.identity = "MSC313e watchdog",
> +	.identity = "MStar watchdog",

I don't really see the point of this change. We don't normally change
the name of a driver when adding support for a new chip to it.

In this case, I don't strictly oppose it to make the descriptions
more generic, but please keep it consistent: Kconfig still says
"MStar MSC313e watchdog" and "... into MStar MSC313e chips". That is
user visible, and updatign it would be much more important than this
change and the MODULE_DESCRIPTION change below.

Overall it seems to me that the only thing needed right now is the
devicetree change to introduce the fallback. The name changes can wait
until after ARCH_MSTAR is available. As mentioned above, introducing the
nowayout parameter will need to be a separate patch.

>  	.options = WDIOF_MAGICCLOSE | WDIOF_KEEPALIVEPING | WDIOF_SETTIMEOUT,
>  };
>  
> @@ -115,6 +120,7 @@ static const struct watchdog_ops msc313e_wdt_ops = {
>  
>  static const struct of_device_id msc313e_wdt_of_match[] = {
>  	{ .compatible = "mstar,msc313e-wdt", },
> +	{ .compatible = "mstar,m7642-wdt", },

Fallback as suggested by Sashiko ?

>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, msc313e_wdt_of_match);
> @@ -154,6 +160,7 @@ static int msc313e_wdt_probe(struct platform_device *pdev)
>  	platform_set_drvdata(pdev, priv);
>  
>  	watchdog_init_timeout(&priv->wdev, timeout, dev);
> +	watchdog_set_nowayout(&priv->wdev, nowayout);
>  	watchdog_stop_on_reboot(&priv->wdev);
>  	watchdog_stop_on_unregister(&priv->wdev);
>  	watchdog_stop_ping_on_suspend(&priv->wdev);
> @@ -221,5 +228,5 @@ static struct platform_driver msc313e_wdt_driver = {
>  module_platform_driver(msc313e_wdt_driver);
>  
>  MODULE_AUTHOR("Daniel Palmer <daniel@thingy.jp>");
> -MODULE_DESCRIPTION("Watchdog driver for MStar MSC313e");
> +MODULE_DESCRIPTION("Watchdog driver for MStar SoCs");
>  MODULE_LICENSE("GPL v2");
> 
