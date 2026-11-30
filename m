Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067531;
	b=IvF0ykVNRxDKY6PTX1LlLK2tilIJSil9xHbJdqZ6COLxdBZHMI3Nb3FPPHTjvS+7trky
	 tALxBQc7mPSLw7O3dexMH2He9f2CislGQUATSTyuYfsASsicFEr9wiEiRnuAbP/B2RbAC
	 Qun5+zqtqSudW+x9u7/GXlVVdw5cXOcPa14LMocniWlXpbqnMjTqnxCgj99u7d3/2B4HP
	 hc3oqhM//Cn2/AWD1mwQ6L9tYHoKummz2Kndm7B0mxFhcafsR9EvGjHz2XXfd6/cdiGXw
	 KeYcTOwaUFz1rS3GLp7r8Vv9d4vmmCD8zvssEPlmCPkDMGuXHYstkxPXv1Hsg4cAWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m6X9/NXyXddgKE996JmYGiLWrVuBkoHAIGWfb7HXesY=;
	b=ODwU5CrVTFWZDVLfrtnid4C0Wa4B1jzsMoCKxxtKlVwWSMNUfG0vWAGOMJTu2XXf5cWd
	 p+Qui85EoVg2u8QKXLRW9owbKDqr1KZa+5ecbBg4gbfhfE2sJfaoun1cqMsZsrGENkpaC
	 McRdeCFW9VBufn6edOc2Kj61+GOptW5pYcIUQ2zZ3pg7mEF3BdC9zRNL+MdhKfOGy4yGI
	 O/kJ0la9uGBggPffMcB4NeORJ0gVDQCnLeEsWgVKOWvjGBWCPZDT9pQSP46qIV/2r6Mh/
	 dLkd5WlQC3/8Srz03jRN2ZuxoIUM6u0FYoxVmQyiW+P3tZFPQml+fIXuFsZxBGxAExQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s40gMNcH;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CCA606A32A
	for <linux-rt-users@vger.kernel.org>; Mon, 30 Nov 2026 19:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CCA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s40gMNcH
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91ebf4cd218so96078216d6.3
        for <linux-rt-users@vger.kernel.org>; Mon, 30 Nov 2026 11:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067530; x=1796672330; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m6X9/NXyXddgKE996JmYGiLWrVuBkoHAIGWfb7HXesY=;
        b=s40gMNcHAcXQ/0o+JJhg4liwjRrFBbT7ilYfahOzxqf2jbqR7XsXwgF4YIvKYNCiDr
         OCMdcLwFyESKT+o8anol8JHQ+JAitPbm6Bd7DHODd1QboB4yn3pJLQr6X9GwIniBaWaf
         xallnu8thv6I6/6GOIsqb4vMT9p+ablLTFUPHqbAz075Amk5Ja4Svh9ygl6KeJ0lavAR
         uhBqA0mXZhwFJOByXxfDjy8MNGp0Xo/3w81eh9VxUTNp83E0b/pAGf4ZjGf9uvlSxRmG
         5ZVd96UWnKvPBBUx5A5VPyXDsAFiFmhrZ1LttkxoMbDUI6dkj8j+ygst8E75pbBRqbGe
         lj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067530; x=1796672330;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6X9/NXyXddgKE996JmYGiLWrVuBkoHAIGWfb7HXesY=;
        b=v3mjuW5eZ7k3vBreUxdrFfz7F5wNikXrNWyJqz21aLqSSn93Qw4iQLnWkm05MlmZlr
         m4Gcen/qg7LdZo+/MNp8gGjPdvjmNgvF/YftnNem8q6v8nrkUkUcSNzosw74/43H+89y
         UIfH4JWnoKNYFCOCN8KUZn7UymmY7veYASzsv9lsZoc0LhflrCHrbUC1KUBwVGYPb0x9
         3jBXfQyJ3t10JtCM0ZnKw4n0E9jhevf4gsrD00Kny9iVnkYS6yefiO1hfpueoqqBhn9h
         ze6GaTs8QyCU2scQqYh79h8xMA3VJp+oHufXOhg7Jt2PE6egy2cOTC4eAt9AbPk+EMzB
         Wtxw==
X-Forwarded-Encrypted: i=1; AL+hErHzoPaANm580KJ9c1nxfYpwDuwhqEO1MnfQ/XQvpL076FeaOFH2UPlE06izTSw7NWiWDTkX5CT2fMK9HHo0hA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NmmFEF7kps0nBp2uRltXplmzWtTah39LauEOfiDiDDFlX9KkS
	Vy3V6Lq1BFSpCgUmUOc3kkDajER30EThoMqzX1n+WZC1lq0hIhUx0rNeUf+HZA==
X-Gm-Gg: AZFdTZduUx0A5X5oTBNlLDHWqSo+2wuAcH1VHFyaBkzDcPAeTqC6EXWC4/D6P1v0cC8
	ns8A2FrUOg4zii+lls/SPn0YZhZjwwOu556QzZeXIyn+DJTC6FfWy6aV1Bl3lQyobpSEjJCgLNv
	hLCE4wqw7Enesa52kmCMBt28O9XcoLNEmphI/3wzw08OfT/6KoIJa5GRWbwaCY/8gAcoX6MkznT
	oohegvALCvAbBE7eTdMSqvXOz6Kd/A90bIwv6XqPqAZ1INofBMddSvYdBQH4HcM7gnW6vqQFBBO
	nTiEeqgIGy4soY5FjnJdh49pRzAPZtkxxPciPpJ8oTvmTFcy4GHXtBaDT8ieCKZjSv16KjFELUq
	CEqVLlgrnvSqQVmyUr+KtHnfGKOmzZCigH7gg3xZkvtzujFo6n5deY+NJpKFQ0oQzQPdQABkhS5
	kDbx/pNIH/X8k1s3tX+TPwABCEraxSL27lB579aZstYRUgBu1ZzvOdyaSj94jcmi/HCjUsJ+xd/
	OfuiwqseZb7TTYZ6uFzTQME1Us6MtO9I2o/8x1NmK7egmxHVYdR8k56ij8ENcca95xSQ8ZvAxMq
	YELNo7xOuRlMtR6M+BHBc5nHVB/wVQwF/ya+/KH/TCziVe8JbKJIzz6jewkg+mxbR88wEAW1e9X
	W
X-Received: by 2002:a05:6214:496:b0:921:425e:ce17 with SMTP id 6a1803df08f44-921425ece58mr572629636d6.53.1796067530256;
        Mon, 30 Nov 2026 11:38:50 -0800 (PST)
Received: from brigit ([70.53.46.49])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm300628146d6.0.2026.11.30.11.38.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:38:49 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
Date: Mon, 30 Nov 2026 14:38:38 -0500
From: John Kacur <jkacur@redhat.com>
To: Yaroslav Hryhorenko <yarik13371337@gmail.com>
Cc: williams@redhat.com, linux-rt-users@vger.kernel.org
Subject: Re: rt-tests: QNX 8.0 port, would you take three small patches?
Message-ID: <aw3QNRSCFuAUgEh2@brigit>
References: <CANTFvqGaCZq4huxya4um4zpoa7tGSKA_Og8smcE9ssgteVrbKg@mail.gmail.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANTFvqGaCZq4huxya4um4zpoa7tGSKA_Og8smcE9ssgteVrbKg@mail.gmail.com>

On Wed, Nov 25, 2026 at 03:45:58PM +0200, Yaroslav Hryhorenko wrote:
> Hi Clark, John,
> 
> I ported rt-tests 2.11 to QNX 8.0 (aarch64, built with the QNX SDP's
> qcc, run on QEMU) for a hackathon. Most of the work lives outside your
> tree, in a small shim that gives the Linux affinity calls a QNX
> equivalent. Three changes did need to touch the sources, and I'm
> writing to ask if you would want them.
> 
> All three are inside #ifdef __QNX__, so nothing should change on Linux.
> I have only built them on QNX, not on Linux with the QNX paths off, so
> please check that on your side.

When you are trying to get your patches included upstream, the norm is
for you to do the work yourself and not ask the maintainer to do it for
you.

> 
> 1/3 Build cyclictest and the libraries on QNX: no SCHED_DEADLINE, no
>     getcpu(), SIGEV_THREAD_ID is SIGEV_SIGNAL_THREAD, no /proc/loadavg
>     and similar, and pip_stress needs fd -1 for its anonymous mmap.
> 2/3 pi_stress: QNX has no thread attribute for the CPU mask, so each
>     thread binds itself after it starts.
> 3/3 ptsematest: the test unlocks a mutex from another thread, which
>     QNX does not allow, so it hands the lock over with semaphores there.
> 
> The patches are in git format here:
> https://github.com/Fuze5k/rt-tests-qnx/tree/main/patches
> 
> If you would like them as a proper series on the list, I will send them
> with git send-email. If you would rather not carry QNX code upstream,
> that is fine too; the repo stays up either way.

Please keep including a git repo in your mails, I appreciate that.
However, I try to follow the conventions for lkml where possible for
software I maintain. That mains, you also have to send a proper series
to the list.

Thank you
John Kacur
> 
> Thanks,
> Yaroslav Hryhorenko
