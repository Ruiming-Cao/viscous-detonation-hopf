import Round2uBatch1869Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1869G144 : Budget r1869Packed 1869 r1869Den 2304 16 1 := by decide +kernel
private theorem r1869G145 : Budget r1869Packed 1869 r1869Den 2320 16 1 := by decide +kernel
private theorem r1869G146 : Budget r1869Packed 1869 r1869Den 2336 16 1 := by decide +kernel
private theorem r1869G147 : Budget r1869Packed 1869 r1869Den 2352 16 1 := by decide +kernel
private theorem r1869G148 : Budget r1869Packed 1869 r1869Den 2368 16 1 := by decide +kernel
private theorem r1869G149 : Budget r1869Packed 1869 r1869Den 2384 16 1 := by decide +kernel
private theorem r1869G150 : Budget r1869Packed 1869 r1869Den 2400 16 1 := by decide +kernel
private theorem r1869G151 : Budget r1869Packed 1869 r1869Den 2416 16 1 := by decide +kernel
private theorem r1869G152 : Budget r1869Packed 1869 r1869Den 2432 16 1 := by decide +kernel
private theorem r1869G153 : Budget r1869Packed 1869 r1869Den 2448 16 1 := by decide +kernel
private theorem r1869G154 : Budget r1869Packed 1869 r1869Den 2464 16 1 := by decide +kernel
private theorem r1869G155 : Budget r1869Packed 1869 r1869Den 2480 16 1 := by decide +kernel
private theorem r1869G156 : Budget r1869Packed 1869 r1869Den 2496 16 1 := by decide +kernel
private theorem r1869G157 : Budget r1869Packed 1869 r1869Den 2512 16 1 := by decide +kernel
private theorem r1869G158 : Budget r1869Packed 1869 r1869Den 2528 16 1 := by decide +kernel
private theorem r1869G159 : Budget r1869Packed 1869 r1869Den 2544 16 1 := by decide +kernel
private theorem r1869G160 : Budget r1869Packed 1869 r1869Den 2560 16 1 := by decide +kernel
private theorem r1869G161 : Budget r1869Packed 1869 r1869Den 2576 16 1 := by decide +kernel
private theorem r1869G162 : Budget r1869Packed 1869 r1869Den 2592 16 1 := by decide +kernel
private theorem r1869G163 : Budget r1869Packed 1869 r1869Den 2608 16 1 := by decide +kernel
private theorem r1869G164 : Budget r1869Packed 1869 r1869Den 2624 16 1 := by decide +kernel
private theorem r1869G165 : Budget r1869Packed 1869 r1869Den 2640 16 1 := by decide +kernel
private theorem r1869G166 : Budget r1869Packed 1869 r1869Den 2656 16 1 := by decide +kernel
private theorem r1869G167 : Budget r1869Packed 1869 r1869Den 2672 16 1 := by decide +kernel
private theorem r1869G168 : Budget r1869Packed 1869 r1869Den 2688 16 1 := by decide +kernel
private theorem r1869G169 : Budget r1869Packed 1869 r1869Den 2704 4 0 := by decide +kernel
private theorem r1869S2304N32 : Budget r1869Packed 1869 r1869Den 2304 32 2 := @join r1869Packed 1869 r1869Den 2304 16 16 1 1 r1869G144 r1869G145
private theorem r1869S2336N32 : Budget r1869Packed 1869 r1869Den 2336 32 2 := @join r1869Packed 1869 r1869Den 2336 16 16 1 1 r1869G146 r1869G147
private theorem r1869S2368N32 : Budget r1869Packed 1869 r1869Den 2368 32 2 := @join r1869Packed 1869 r1869Den 2368 16 16 1 1 r1869G148 r1869G149
private theorem r1869S2400N32 : Budget r1869Packed 1869 r1869Den 2400 32 2 := @join r1869Packed 1869 r1869Den 2400 16 16 1 1 r1869G150 r1869G151
private theorem r1869S2432N32 : Budget r1869Packed 1869 r1869Den 2432 32 2 := @join r1869Packed 1869 r1869Den 2432 16 16 1 1 r1869G152 r1869G153
private theorem r1869S2464N32 : Budget r1869Packed 1869 r1869Den 2464 32 2 := @join r1869Packed 1869 r1869Den 2464 16 16 1 1 r1869G154 r1869G155
private theorem r1869S2496N32 : Budget r1869Packed 1869 r1869Den 2496 32 2 := @join r1869Packed 1869 r1869Den 2496 16 16 1 1 r1869G156 r1869G157
private theorem r1869S2528N32 : Budget r1869Packed 1869 r1869Den 2528 32 2 := @join r1869Packed 1869 r1869Den 2528 16 16 1 1 r1869G158 r1869G159
private theorem r1869S2560N32 : Budget r1869Packed 1869 r1869Den 2560 32 2 := @join r1869Packed 1869 r1869Den 2560 16 16 1 1 r1869G160 r1869G161
private theorem r1869S2592N32 : Budget r1869Packed 1869 r1869Den 2592 32 2 := @join r1869Packed 1869 r1869Den 2592 16 16 1 1 r1869G162 r1869G163
private theorem r1869S2624N32 : Budget r1869Packed 1869 r1869Den 2624 32 2 := @join r1869Packed 1869 r1869Den 2624 16 16 1 1 r1869G164 r1869G165
private theorem r1869S2656N32 : Budget r1869Packed 1869 r1869Den 2656 32 2 := @join r1869Packed 1869 r1869Den 2656 16 16 1 1 r1869G166 r1869G167
private theorem r1869S2688N20 : Budget r1869Packed 1869 r1869Den 2688 20 1 := @join r1869Packed 1869 r1869Den 2688 16 4 1 0 r1869G168 r1869G169
private theorem r1869S2304N64 : Budget r1869Packed 1869 r1869Den 2304 64 4 := @join r1869Packed 1869 r1869Den 2304 32 32 2 2 r1869S2304N32 r1869S2336N32
private theorem r1869S2368N64 : Budget r1869Packed 1869 r1869Den 2368 64 4 := @join r1869Packed 1869 r1869Den 2368 32 32 2 2 r1869S2368N32 r1869S2400N32
private theorem r1869S2432N64 : Budget r1869Packed 1869 r1869Den 2432 64 4 := @join r1869Packed 1869 r1869Den 2432 32 32 2 2 r1869S2432N32 r1869S2464N32
private theorem r1869S2496N64 : Budget r1869Packed 1869 r1869Den 2496 64 4 := @join r1869Packed 1869 r1869Den 2496 32 32 2 2 r1869S2496N32 r1869S2528N32
private theorem r1869S2560N64 : Budget r1869Packed 1869 r1869Den 2560 64 4 := @join r1869Packed 1869 r1869Den 2560 32 32 2 2 r1869S2560N32 r1869S2592N32
private theorem r1869S2624N64 : Budget r1869Packed 1869 r1869Den 2624 64 4 := @join r1869Packed 1869 r1869Den 2624 32 32 2 2 r1869S2624N32 r1869S2656N32
private theorem r1869S2304N128 : Budget r1869Packed 1869 r1869Den 2304 128 8 := @join r1869Packed 1869 r1869Den 2304 64 64 4 4 r1869S2304N64 r1869S2368N64
private theorem r1869S2432N128 : Budget r1869Packed 1869 r1869Den 2432 128 8 := @join r1869Packed 1869 r1869Den 2432 64 64 4 4 r1869S2432N64 r1869S2496N64
private theorem r1869S2560N128 : Budget r1869Packed 1869 r1869Den 2560 128 8 := @join r1869Packed 1869 r1869Den 2560 64 64 4 4 r1869S2560N64 r1869S2624N64
private theorem r1869S2304N256 : Budget r1869Packed 1869 r1869Den 2304 256 16 := @join r1869Packed 1869 r1869Den 2304 128 128 8 8 r1869S2304N128 r1869S2432N128
private theorem r1869S2560N148 : Budget r1869Packed 1869 r1869Den 2560 148 9 := @join r1869Packed 1869 r1869Den 2560 128 20 8 1 r1869S2560N128 r1869S2688N20
private theorem r1869S2304N404 : Budget r1869Packed 1869 r1869Den 2304 404 25 := @join r1869Packed 1869 r1869Den 2304 256 148 16 9 r1869S2304N256 r1869S2560N148
theorem r1869Part3 : Budget r1869Packed 1869 r1869Den 2304 404 25 := r1869S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
