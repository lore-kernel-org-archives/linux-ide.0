Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153337;
	b=KIgl7VdJDKo4wAd62iTq5R8Z/4KyhjZ5TrzFzyWhFBsnUKDQcf+/yu1/q6jX4bcVpm/h
	 LfoXoC7o8T1MOfNjcdNxLtWd4OplxMa7NQCwh2B2qjMEdw99wdYS9kFoCvgThjLiF9Hc+
	 WDcAJbX3kKcd+4zwhgRnXBdaTfdJpwkd04+ZmhFHg2sXcjbtVs/kHDbEj5fVhxa0cVrgC
	 YpYPC3nVm6eYWQu/aKaeaKSyPvTUxzDTnHGEbg9xc7CH+xO2kOIYudyMZpFKLziXvx0vL
	 Hu2DpOHFBkob33fRN+J53QWYY8qanIOuT0jKpDM4enyH2zkuysSnv8J1Uw7hLESsg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153337;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Reply-To:From:To:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=fBUasaLB7Wj46zspUMVmJ9oym5+HF3VDt+XVwCqtMSskuiKVm5WFxGHzgEO6corCl8b6
	 nag6N3sMV95c1dACK/LPubxujqykFaYeSv7LyIvobBuAcPsGm//A23L4Si4nBEgdUuuOB
	 NyPwe21WFUuljm41BZIHzUFAJeuJfe1Yr06M/KywSqir+En+Kb5iVCMMLW+OOI/W2kDw6
	 g6QzZlJTVZvGHRTKhm0+Pid0sODZVSO7mExm6HGQt4eqClGuWZThJvE2vbgYs+mCUMVUp
	 fjX/XrMIb+0zUlIln+Ij1JZ3Xuy52Gm7+0w/rcKof49tfVw76fLcBRNRUbiUZtD47yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ellebelle.com.au;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=UJboTLWT;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="s/BhePut";
	arc=none smtp.remote-ip=54.240.48.37
Received: from a48-37.smtp-out.amazonses.com (a48-37.smtp-out.amazonses.com [54.240.48.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F03606A31A
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 19:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ellebelle.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=UJboTLWT;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=s/BhePut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=kt3co6kucy4gs3ltu5eavzfgscaknibp; d=ellebelle.com.au;
	t=1796153336;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=UJboTLWTyDve9Gw9DlDjUkerYRYP7iJtBrOk1cU5+82qRFaCHQzzcQOmHcEwXisz
	f1HX19wGUMfwSBehW2kP7QpM4ZB4EnV4fnB+cQ4gzYAhl+s9jHR64FWjTXc93SUw0k4
	kB4mEsZkcrc2JTpYlO04id8aYhVHUiYz/XOgGteGYUkhLEYJHUJEWTChsg1uytHzkIp
	ImSeqZ4+VuTIFex+2ejPc/RuvTKA11kTavvSFdF5U3biEx2bp0XwJyPLHrmG0L8ChsQ
	yDmC2LNr+ci3qHgfhX038o2AcyUCSpSWjJaPNVbC4IbiJ8sK9RbFI+XgwdGaaBDusJs
	+G7X3BK+jg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796153336;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=s/BhePutE4fIdGXr4BccR0Da2tYrJOzwZQOO72FUmjndHIXZDVnZ3tIFhkQCdUA1
	bnCNProD7+GmTjw4BLeelU/CETJkmzGJPU0ZtxFF7FfVsq0lo+TZJLI3pe1wt0YpJ0B
	LREZMNXGMU1YMcRq4mJaKnBKz1dgPiWD7QLkcc6A=
Reply-To: account@financelimited.co.uk
From: TW - Finance <linda@ellebelle.com.au>
To: linux-ide@vger.kernel.org
Subject: Refund Update...
Date: Tue, 1 Dec 2026 19:28:55 +0000
Message-ID: <010001a23314e0af-ffe6d2da-a65b-44e3-bf00-9e47f380e6f0-000000@email.amazonses.com>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Feedback-ID: ::1.us-east-1.irwIOCDiAcdB/X3yFhqxUMr+pKAOBuT5ojFT/KRr2Rk=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.48.37

You are qualified for a refund of accumulated Trust Wallet gas fees. Contac=
t us for claims process. No claim or processing fees are required.
