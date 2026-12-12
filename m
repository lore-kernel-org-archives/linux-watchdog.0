Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118648;
	b=Z+lkEYBIVM3UtMn+e72QNwRnK09cNqHI5S7TKZZLVigpJGc8hK2hZdWZ8dkkM7hDqwbp
	 PSs2FuAju6OOvA3l3O3WrIIltwwWYZzqi4Vu1ufuRwqWVahbNA80wV9lDQwd8byTAJgIC
	 Pzt1tVjnmK2sK0MVh7EZ07egNSUkyLIIT14E7fT4zUSFseacmaH38mglRc4Vp3bQYK+Vd
	 o9wrw6F7CLtk5EVw2ZrN6CAW6depETmiZailelt90vogqibZ45Zj9FgKPeE1INQyi+LOg
	 RNyv5tPvVEYPH3aAlsOe8OPgPStqnQR4PQ1CxaQQAmXdnnC7/tvPm39LaOi1b9qMKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ce/a0pdsTHtJ3OSHiwz22/j2lN1oQUhBbnmP+bcPhVM=;
	b=e/tuBTx3il/PVqnmfEEPuwx08muiPxIco4P44E94iKGcFqmS/j6j4I3xh18LCqAp1Vio
	 KEhaO9OwkyqVJIPS9OH4kO7LdOyROG4JF4QxgU7ExlEm8OwNlvcyxiYtM+76arBXL5Bqm
	 9SRzUDFBly91iA7I6TEfhcCDh9zjvf8Kqx9m1fQvvt6Ewxv/FKPAD8Q+g90R8/WW0h5Xs
	 gg6BJxNwey6nubl4j/I0SHj3t5qmVwy9c5sZEOz74bnD9yLQ/lfJEULJgJvxSGV3QEyqP
	 Vahi699+Zu/gZYjuC97ioLpVnddD8NAT9e+OsvDtZp0X1TTHUlKqQeXsZaFU5HfY9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdSgn2PO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC6F606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdSgn2PO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so3215894eec.1
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118647; x=1797723447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ce/a0pdsTHtJ3OSHiwz22/j2lN1oQUhBbnmP+bcPhVM=;
        b=LdSgn2PONnsYCXK3VCYyNQ982khJKn1rq6EPrhqVzNK2+VjTi6kuzmVjPp0+k9YBdj
         c+AfboMa9daBloLW53P/CU1vmmpcqMy6LyxXS63A9RUzQ39ftPmtpLdkktD9HqOwlK9u
         kl1DrFcYr/7iM9l9gfmEvwgGUejCOJ5BimiZ3pBaP0wRyQqh0e33zPy9xydg7XhIryrZ
         RCynJ9khLziknBfH52GoPAudc4X6+tDrSETfTLTEPpMH8fp237j477qUy2ueCtBeaOzL
         LFVscmtLdVliDVirFEi4nwT0y4p+PfgjhuZiiy+TDeDwSFQUv/cquIGeJHpQVCxhZJRP
         vlFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118647; x=1797723447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ce/a0pdsTHtJ3OSHiwz22/j2lN1oQUhBbnmP+bcPhVM=;
        b=pphNd0bjxgWm0KY7tNN+d0e68WQUMc9qtJ3GHTT39oMSI7AUHfthAxae9ZzqY1MCMx
         S/iNWyWZFjViS84fft653mOsDcS6455/V/WrVKbyj3p8I0XQ17S4yh4Tb1T0FA/7gzKq
         CArfacCiwC0qgNcbjgs81Euojk21Jfh36QyYzxMx/GBt+8WBo2U5jOgb4F11luS/gpxP
         yWB0mqg1hsSk59bGKcRiQ+REcnlTJanFIGhd+Ks52uFQbbwNkaTUg1jHBlrd3KHnxhg6
         smYarJ4+hUtVhWyJDdMRUXSKirDvojzptBsC4pUMad7CSSwDgM50w5IVPteDISVUwI5i
         pyJQ==
X-Gm-Message-State: AB4q+uH0CkjlayddCxdOfmGWow8aRkgBlwQLj1LxBJZ0hPgxgBWPC0Ua
	8zoVSS19E593Ls0phf4Qt6cvrfxIjNGQcn9J1pG7VlHnNtEldGWrB5vJ8XI19g==
X-Gm-Gg: AZFdTZesT+25gYpwbP1jh1AygiLdLHT0YMDgpcnzGorpRaNs1aeTACFTurbcYzt3fCH
	u8v9mwjfir4pl/3IsI3RZAORFwOxp+bafFaR0H1Loqz5CuLxM2O5gc+gtj3CAKQbGmN8e/szbiD
	oQAaHXmhfgQ4ut4zgI4tUGGcD2ZgweFsUVg+8/ZwklPA4VB47IteFao7qlXRQqNnuohNZwOav9t
	we8RHdkmPc4QklTtfEyTnTdVo7F1XRpbeGdYG4l4Mkp9Q0LOjG6QVN8SwhNhDR8KRW0xFXwMY7M
	Xj+C/gCSwsDGeo71m3/HEX8IZVfJXcb0fWq5nxABzdoSdlWEerbai7lTzPqs+RU9vOrZJtRL+ol
	eGIzqCH/Ff2W3NJe1tifp8ePXNx0C2cnTvwx5nCQ6CprgSM6ASHTqq5FyXOzs0YqPx9TU+0z2Ch
	EEb+17iSEFO0gyoYrct+N9KBgTyqroCmZt973OrSiLmqEXbovZ+M7GK02Xp+ciz+A7BiWu9Foyz
	swIZjEwUgg1vWF1OcbtkDYDROtbXBWaZcsG8rn327N/b1v4lICIVaMe3ORE/NAt2GgqpFto9otz
	Xf+Y0JOkRNvw/6MxONLveu6vL7V2I9s/yi5zV6luBKlt2OEve/fm2rvK7v99g8jFRph+6f1tgyJ
	lD3SdFayPoB2uDUCnHwqthEv+LY4kMjXWQ4L9t3Dfpwqa9eSMwqUjZ5Neyn2gdMIKQGrTYHZaJs
	yZYTftAT53d7u9VwyuE4tCnprcPK0QipeYzHv7YtlYZc712qLpHfjv3teBC0uMF+JLRnbKKauM7
	aWjzMCN
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr3311147eec.14.1797118646943;
        Sat, 12 Dec 2026 15:37:26 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:26 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v6 4/6] watchdog: booke_wdt: wait for the other CPUs to update the watchdog
Date: Sat, 12 Dec 2026 15:37:08 -0800
Message-ID: <20261212233710.415874-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212233710.415874-1-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver sets up, pings and stops the watchdog on all CPUs with
on_each_cpu(), but does not wait for the other CPUs. When the module is
unloaded, it can be freed while another CPU has yet to run the function
that stops the watchdog there, and start, stop and timeout changes can
return before every CPU has them.

All callers can sleep, so wait for all CPUs.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 9120fa96d101..4a63c54d36b9 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -150,7 +150,7 @@ static void __booke_wdt_set(void *data)
 
 static void booke_wdt_set(void *data)
 {
-	on_each_cpu(__booke_wdt_set, data, 0);
+	on_each_cpu(__booke_wdt_set, data, 1);
 }
 
 static void __booke_wdt_ping(void *data)
@@ -160,7 +160,7 @@ static void __booke_wdt_ping(void *data)
 
 static int booke_wdt_ping(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_ping, NULL, 0);
+	on_each_cpu(__booke_wdt_ping, NULL, 1);
 
 	return 0;
 }
@@ -203,7 +203,7 @@ static void __booke_wdt_disable(void *data)
 
 static int booke_wdt_start(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_enable, wdog, 0);
+	on_each_cpu(__booke_wdt_enable, wdog, 1);
 	pr_debug("watchdog enabled (timeout = %u sec)\n", wdog->timeout);
 
 	return 0;
@@ -223,7 +223,7 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
 		return 0;
 	}
 
-	on_each_cpu(__booke_wdt_disable, NULL, 0);
+	on_each_cpu(__booke_wdt_disable, NULL, 1);
 	pr_debug("watchdog disabled\n");
 
 	return 0;
-- 
2.56.1

