Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744454;
	b=f9GhZR/r7hbu2WdiozLBPVqJ3hQ5ZtDbkRIO7hkyIi5rWrtmz5THIckDz+uxQEajcz+g
	 vN7V/XWv5k/KeBj04/7jkzwSOtGmyAHdL9MgqyW8TnwORS0N04MmumHfRV9dLkPwdgrMV
	 3NN9uCYHYTkAiz9lZtrAtKYkYoDvDtPq0Di2LwXPZccfcH13olF4kXiYs4WvXyQ+bZHKc
	 2RMoehK76sQKhFKJI+5E3J/HIActaGqaZEBCOHogi93OS+rF+RnhZ7ugI+gMnNUgjdmfp
	 cm7dc5zL907jyZTbzcd9P5T07yCIuC/B1yM9OeMSLXj2EVFqJr/y4XlF56pvvj7O2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744454;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=lxVjQ4hO1Z66wWkhV5B72I0KUmu3QkORKdckVUsqeH4=;
	b=JJWn0XiveGNCRydpoqBs0vGAxjiADau9Z066vEEdKCM/pNTr0HEu/wqu3/kR3M6idIce
	 pcCgK4VHQTBvmIqJiaBaFDo6FnZhjvTGdWG19XjplaItShusdeeVDVHruVCU/S6jwQzds
	 21IX3MKhDHP7+KUI3JllyUfnYn6/NWaBYgIQitWUJYCTUDvPlN2d55cIdn2SFd7nWNECh
	 aYqe3oiMwxjLZtxzvKT3iExj54XqVE39pkwkRSNoeyiadTexLLcoQSo/vWVGzc3MCnnWo
	 wI5IDqn5S3aqbNaofg1CDqoiodA5arQe/57KTIWikjUuf+DduCbVGz423PqeaFRtzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=G9Qv6gJk;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37BE606A33C
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37BE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=G9Qv6gJk
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id avjfxCaHSVK9UaxJFx0njx; Tue, 08 Dec 2026 15:40:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axJExqMJgl0cZaxJEx0NWJ; Tue, 08 Dec 2026 15:40:53 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b182505
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=BZLYBcVZHIhoVdXYYtAA:9 a=CjuIK1q_8ugA:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=lxVjQ4hO1Z66wWkhV5B72I0KUmu3QkORKdckVUsqeH4=; b=G9Qv6gJk9OgRodguVJXwOvmdf1
	wjOBVzL2ZWKTR2iQM9BpbM/aVNdZAyY1KkI5rZ/BBz9RKLu7RmzzUCrMedLOSkk5GEUPvvZLnPLik
	GWjFy9Flf84Xk44xTP9L7BmCoeoEIdusAscbd84W1/EAUFhXJyMDItobQTqq5jinsDbiSGzGN1WvF
	XjzYgUB1+Mgo71VHa0KZ1VkMqX9ZZmwzjJu6mcTJJNTJR730veCROEbhu8w6Cv+aIj9mPNAmfQ/mB
	Am7ZBsumIEEPHIIA+CbJM2LgJVxtwp8gyXbdj+nyH9zMXOnLLFfHAmp8ddet3uuiAiOTD+TvQ7y+Y
	zIi9udbw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54052 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxJE-000000002Ku-145f;
	Tue, 08 Dec 2026 21:10:52 +0530
Date: Tue, 8 Dec 2026 07:40:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] watchdog: octeon-wdt: Serialise countdown and IRQ
 state with per-CPU raw spinlock
Message-ID: <bd18e220-9d20-43a3-abf2-af049c310235@roeck-us.net>
References: <20261208125014.4059679-1-lee@kernel.org>
 <20261208125014.4059679-4-lee@kernel.org>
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
In-Reply-To: <20261208125014.4059679-4-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxJE-000000002Ku-145f
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54052
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOo0rmCwxeLijgluydRJvQ3WzeGCOxCyJsjYEv8p5XnylYgoj8aFbMZHR8dUnirjQ43wEhwAw0z7OnW7IcWm0/TviEvnz9kyDnKDoAPWu0LoULnVMMEi
 4SYTuZuJZWcPtKtqQPHGsy7uq/98nIe9NZc7mvSCwc9xjgh2MsYknXiV/ORRprL24V0UHMIa9H27T5oXUfzzqQ2AAPbhWCajO1WTLt+zOq9LJ72n1fsqHQ60

On Tue, Dec 08, 2026 at 12:49:57PM +0000, Lee Jones wrote:
> octeon_wdt_poke_irq() runs in hardirq context (IRQF_NO_THREAD) and
> updates per_cpu_countdown[], disables the watchdog IRQ, and clears
> irq_enabled_cpus without locking.  Concurrently, octeon_wdt_ping()
> writes per_cpu_countdown[] and tests irq_enabled_cpus in process
> context.  This allows octeon_wdt_ping() to miss the cleared bit and
> leave the watchdog IRQ permanently disabled, or lose a countdown reset.
> 
> Protect per-CPU countdown and IRQ-enable state with a per-CPU
> raw_spinlock_t across the IRQ handler, ping, and CPU hotplug callbacks
> so hardirq handlers on different CPUs never contend with one another,
> use READ_ONCE()/WRITE_ONCE() for do_countdown and countdown_reset,
> defer enable_irq() and panic() until after the lock is released, and
> guard online-CPU iterations with cpus_read_lock().
> 
> Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
> Closes: https://sashiko.dev/#/bug/linux-1d98fa88-4055-42e9-b51b-69f0073793a8
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Note that I split the patch into two parts: One as bug fix, and one
to address panic_on_timeout handling in watchdog-next.

Thanks,
Guenter
