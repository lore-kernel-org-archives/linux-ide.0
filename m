Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282184;
	b=YIDI1l9zoLReSIw5RfSJbS+sV/8GQXhTnT6PXcc17WYBhEztpq2YXKwPcJHmbDzXUPNl
	 zD2zM1V2ZDkxVBcCpWbvxMmp5pF+gG04A0izSgOcdbGts3BS60jZG2YZK+1JduYN2Y3+V
	 ZG/vn+huXE0hhYWa9+VQKcJOsUeXY9y6Z9I+rb5PLfbd4X2kJDpMW6QhxWSEEdqgunDoo
	 5uHTO6APMMAI/WrwEYmglwxj86UhbtqquMh+U71Nx7rlDnzBu6kkQcMnDR/2fK16Xl8Fc
	 p7RH/c00yFvKFFIzfMq/K0tut1vKqd8EP3xb3zLWktDoDNvts1CiAPp3i0MSEwSK1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s0AI1irzlcSkuWJh+4O/KWtDLoJd4202owli6INkDu0=;
	b=khwGkrlcrb3pvjEjGqiqJgnC8kpwkYZn4P4nkpNK4fpQpEacaqA/NhYGc3oY7I2jj+WC
	 Tm4yPrriiXc99IHvf4o1TZj91WmVnnl6D3+XbABiOFRuViQu9pllkQTff6GZCom9jhhbt
	 4WNGIWPKsGAfd70qD0c0EkdIZBCb/DAPxMcmN5Ip19cbrFxxP/5KGSAxGgBQuwnAI+Rb0
	 jKuyWpFE7nvchRfLAfeEoMvOx9GrG074baS0CXRhvmhsfocdYPeSIN3L1Vy463kzwnkW5
	 ijdDh5uSQhDuYKZDio2SFsqTJeLEz1/KedkiJO537vPT8gaeCM7co4hv+LiC5pTBoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDQG4uOS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6502606A31D
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 21:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6502606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDQG4uOS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso20278f8f.1
        for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 13:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282182; x=1797886982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s0AI1irzlcSkuWJh+4O/KWtDLoJd4202owli6INkDu0=;
        b=YDQG4uOSN43NtCZrFKDpLtoPvlXr2Uh/8wvEXGdaAw/BuPdkkudEVl5Dn8fHhtF6gw
         Jyc6xMirtr8ljVDmMJAAqbOQjZ25uXEKQdfXa+ln3eYZTveCD/0xYQQZI9urEz5C3O4z
         vAkOYFOsZRDYTzXCVX5Rj0kejhpoxwKrpA8T6jP+0QyUtnt6KQjGX4fbwUoKSLXwoH09
         /XPpKCaQYr3StXOQd/h6aStEKUoJMO4fGK3GRor0I0Xbx3ZJYM0loo0xYYi4krTaoklp
         HQVObUtu5DJDSD8Xtkn1BfmxQU5J1gmL01MQkewXkNIFBn+ANT7eTAAagy6ODq9Qnb/S
         t3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282182; x=1797886982;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s0AI1irzlcSkuWJh+4O/KWtDLoJd4202owli6INkDu0=;
        b=Sle4JP/BLRvnn9biAPhiQEchxmA3MeTNh0rS8sUete7hRtTcnAVymrjerq5FfbScOb
         kE+EkIJ3cWRaUnjf9Ysry6TgIPOm660EW8731yf7eLNUeGPqEvLCqHvt5jKtDsTe75kP
         fhkX4a7WOzvEBIe4S7SUWl08HD1W3lk9z8IbpMftVIP4D7mv7gr1KRdmba3flH0bQNIf
         8lgfRkKSHNRyGJiTtJSyZGhuAhpdIKxb/E09G297UjRBNNrY2dRHaV7dXOusZQiqwzCz
         GxZ6oVICa1kXScyIjDJdWK9gsFIzay59pvdXuJQJZch9knMV3XkrNvxsIGa6GVd7KHKs
         D2jQ==
X-Forwarded-Encrypted: i=1; AL+hErFxKS4VQKJZhoXro1Jqk6/uG7SjUqnmNdrwr440S/X/0bmOiQvXUG+09H7IA0+2fLmpzaOZSPfFGx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzk8RODgCLUgVhiZrqLUwsVqW1tJfZFb4MVIl3E2D/pCwE3hS4
	WQJHnzJ3ausSFchWYxGJgH5vUYY1QqzyNjLyeLX9iBREnwfQty7QqCICa4Da33C3
X-Gm-Gg: AZFdTZc9I6HUAX5iXRdwwDVCrK/QWGdVNXqChbPXaMzYDDKzWQSNbF6CiEsMI6EXrv8
	w1Kd4GOObDr05ES+XNIw53HXvmoI5Wn5nWAoBjlWLfrQHyYSLflzBUYDmK4ORBA7M3aFjf2Wtyi
	KqVx81/sOl1LXTvsS5Wra2tVk5uHf+BXQV+qHR0YNyVsPMHOaQ1qZcAFA9d/z8eB5aPpOK57Ek/
	TsqSVOOIoid9V34KhcFbNp5yJZnIJ7veTFzG/OzLRlkO4CpJSHjySPhbUSgfEKm+PZaJZIWuRRU
	ilbZbY35mr5QtZYbqtexZtUXkB162INn3tdNBuwGwtAWWGveUZUYqGK1X+1MQoE5SUo7g4nlTbj
	iCIZWbo52a1K7DnG7JKRnpv4Bg4R16M2TViH+WNyBzKbyjA4K5BFFabCGCYkuCgE6cNElr5ArfZ
	5tYu9Met5c+PwTbDBGZgcSxM3+vo3y9YV/U6zPY1qyHJZ23pIis693bAA9F94NTCsd7GwB+6iLG
	0Zmx8iEQ+aGGC1UsgYYv8NolH21siDY7moYLBrFFb6MDAcWuCIqZ9GHnDdFEcEn/M8zwud1mrBf
	roN49KrXiC3KksPAlwyn73cScowMGnt22mXbyknndTzlSq2PnXnoI2Zt73gVT1dJyA==
X-Received: by 2002:a05:6000:61e:b0:4a7:518f:bea6 with SMTP id ffacd0b85a97d-4e55823f498mr13160831f8f.28.1797282181786;
        Mon, 14 Dec 2026 13:03:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186eba5sm478417f8f.6.2026.12.14.13.03.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:03:01 -0800 (PST)
Date: Mon, 14 Dec 2026 21:03:00 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org
Subject: Re: [PATCH next] ahci: Fix ahci_led_show() to actually return the
 status of all the leds
Message-ID: <20261214210300.3213fc30@pumpkin>
In-Reply-To: <d5850519-0d70-4482-8295-e5a14c1373eb@kernel.org>
References: <20261213113437.1425558-1-david.laight.linux@gmail.com>
	<d5850519-0d70-4482-8295-e5a14c1373eb@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 15:39:57 +0900
Damien Le Moal <dlemoal@kernel.org> wrote:

> On 12/13/26 20:34, David Laight wrote:
> > The code loops through the links and calls printf() for each.
> > The return value is the total number of bytes written by all the printf()
> > but they all write to the start of the buffer.
> > Replace the printf() with sysfs_emit_at() so the full output is generated.
> > 
> > If the output buffer isn't zeroed (I think it is in current kernels)
> > then the read may leak random kernel memory following the first '\0'.  
> 
> sysfs emit handles that.

My guess is that current kernels return a lot of trailing '\0'.
But I didn't check older versions and I don't think I've a system
to test it on.
It was found by code inspection.
(Fixing the build having changing to sysfs_emit(struct { char c;} *, ...).)

> > This has been broken since the code was added in 2008.
> > Clearly unused! The output isn't even that useful, with multiple 'links'
> > (whatever they are) you need the link number as well as the led value.
> > Compare with the led_store() code which extracts the link number
> > from high bites of the value (why isn't it "link:value" ??).  
> 
> This is not describing anything related to the fix. So I will drop this when I
> apply.

I should have moved that bit below the --- when I edited the commit email.

> 
> I will also address Sashiko comments about this commit message. No need to resend.

Two stupid typos - thanks.

> 
> Thanks.
> 

