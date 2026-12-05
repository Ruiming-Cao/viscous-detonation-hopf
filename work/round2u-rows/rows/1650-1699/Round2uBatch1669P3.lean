import Round2uBatch1669Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1669G144 : Budget r1669Packed 1669 r1669Den 2304 16 1 := by decide +kernel
private theorem r1669G145 : Budget r1669Packed 1669 r1669Den 2320 16 1 := by decide +kernel
private theorem r1669G146 : Budget r1669Packed 1669 r1669Den 2336 16 1 := by decide +kernel
private theorem r1669G147 : Budget r1669Packed 1669 r1669Den 2352 16 1 := by decide +kernel
private theorem r1669G148 : Budget r1669Packed 1669 r1669Den 2368 16 1 := by decide +kernel
private theorem r1669G149 : Budget r1669Packed 1669 r1669Den 2384 16 1 := by decide +kernel
private theorem r1669G150 : Budget r1669Packed 1669 r1669Den 2400 16 1 := by decide +kernel
private theorem r1669G151 : Budget r1669Packed 1669 r1669Den 2416 16 1 := by decide +kernel
private theorem r1669G152 : Budget r1669Packed 1669 r1669Den 2432 16 1 := by decide +kernel
private theorem r1669G153 : Budget r1669Packed 1669 r1669Den 2448 16 1 := by decide +kernel
private theorem r1669G154 : Budget r1669Packed 1669 r1669Den 2464 16 1 := by decide +kernel
private theorem r1669G155 : Budget r1669Packed 1669 r1669Den 2480 16 1 := by decide +kernel
private theorem r1669G156 : Budget r1669Packed 1669 r1669Den 2496 16 1 := by decide +kernel
private theorem r1669G157 : Budget r1669Packed 1669 r1669Den 2512 16 1 := by decide +kernel
private theorem r1669G158 : Budget r1669Packed 1669 r1669Den 2528 16 1 := by decide +kernel
private theorem r1669G159 : Budget r1669Packed 1669 r1669Den 2544 16 1 := by decide +kernel
private theorem r1669G160 : Budget r1669Packed 1669 r1669Den 2560 16 1 := by decide +kernel
private theorem r1669G161 : Budget r1669Packed 1669 r1669Den 2576 16 1 := by decide +kernel
private theorem r1669G162 : Budget r1669Packed 1669 r1669Den 2592 16 1 := by decide +kernel
private theorem r1669G163 : Budget r1669Packed 1669 r1669Den 2608 16 1 := by decide +kernel
private theorem r1669G164 : Budget r1669Packed 1669 r1669Den 2624 16 1 := by decide +kernel
private theorem r1669G165 : Budget r1669Packed 1669 r1669Den 2640 16 1 := by decide +kernel
private theorem r1669G166 : Budget r1669Packed 1669 r1669Den 2656 16 1 := by decide +kernel
private theorem r1669G167 : Budget r1669Packed 1669 r1669Den 2672 16 1 := by decide +kernel
private theorem r1669G168 : Budget r1669Packed 1669 r1669Den 2688 16 1 := by decide +kernel
private theorem r1669G169 : Budget r1669Packed 1669 r1669Den 2704 4 0 := by decide +kernel
private theorem r1669S2304N32 : Budget r1669Packed 1669 r1669Den 2304 32 2 := @join r1669Packed 1669 r1669Den 2304 16 16 1 1 r1669G144 r1669G145
private theorem r1669S2336N32 : Budget r1669Packed 1669 r1669Den 2336 32 2 := @join r1669Packed 1669 r1669Den 2336 16 16 1 1 r1669G146 r1669G147
private theorem r1669S2368N32 : Budget r1669Packed 1669 r1669Den 2368 32 2 := @join r1669Packed 1669 r1669Den 2368 16 16 1 1 r1669G148 r1669G149
private theorem r1669S2400N32 : Budget r1669Packed 1669 r1669Den 2400 32 2 := @join r1669Packed 1669 r1669Den 2400 16 16 1 1 r1669G150 r1669G151
private theorem r1669S2432N32 : Budget r1669Packed 1669 r1669Den 2432 32 2 := @join r1669Packed 1669 r1669Den 2432 16 16 1 1 r1669G152 r1669G153
private theorem r1669S2464N32 : Budget r1669Packed 1669 r1669Den 2464 32 2 := @join r1669Packed 1669 r1669Den 2464 16 16 1 1 r1669G154 r1669G155
private theorem r1669S2496N32 : Budget r1669Packed 1669 r1669Den 2496 32 2 := @join r1669Packed 1669 r1669Den 2496 16 16 1 1 r1669G156 r1669G157
private theorem r1669S2528N32 : Budget r1669Packed 1669 r1669Den 2528 32 2 := @join r1669Packed 1669 r1669Den 2528 16 16 1 1 r1669G158 r1669G159
private theorem r1669S2560N32 : Budget r1669Packed 1669 r1669Den 2560 32 2 := @join r1669Packed 1669 r1669Den 2560 16 16 1 1 r1669G160 r1669G161
private theorem r1669S2592N32 : Budget r1669Packed 1669 r1669Den 2592 32 2 := @join r1669Packed 1669 r1669Den 2592 16 16 1 1 r1669G162 r1669G163
private theorem r1669S2624N32 : Budget r1669Packed 1669 r1669Den 2624 32 2 := @join r1669Packed 1669 r1669Den 2624 16 16 1 1 r1669G164 r1669G165
private theorem r1669S2656N32 : Budget r1669Packed 1669 r1669Den 2656 32 2 := @join r1669Packed 1669 r1669Den 2656 16 16 1 1 r1669G166 r1669G167
private theorem r1669S2688N20 : Budget r1669Packed 1669 r1669Den 2688 20 1 := @join r1669Packed 1669 r1669Den 2688 16 4 1 0 r1669G168 r1669G169
private theorem r1669S2304N64 : Budget r1669Packed 1669 r1669Den 2304 64 4 := @join r1669Packed 1669 r1669Den 2304 32 32 2 2 r1669S2304N32 r1669S2336N32
private theorem r1669S2368N64 : Budget r1669Packed 1669 r1669Den 2368 64 4 := @join r1669Packed 1669 r1669Den 2368 32 32 2 2 r1669S2368N32 r1669S2400N32
private theorem r1669S2432N64 : Budget r1669Packed 1669 r1669Den 2432 64 4 := @join r1669Packed 1669 r1669Den 2432 32 32 2 2 r1669S2432N32 r1669S2464N32
private theorem r1669S2496N64 : Budget r1669Packed 1669 r1669Den 2496 64 4 := @join r1669Packed 1669 r1669Den 2496 32 32 2 2 r1669S2496N32 r1669S2528N32
private theorem r1669S2560N64 : Budget r1669Packed 1669 r1669Den 2560 64 4 := @join r1669Packed 1669 r1669Den 2560 32 32 2 2 r1669S2560N32 r1669S2592N32
private theorem r1669S2624N64 : Budget r1669Packed 1669 r1669Den 2624 64 4 := @join r1669Packed 1669 r1669Den 2624 32 32 2 2 r1669S2624N32 r1669S2656N32
private theorem r1669S2304N128 : Budget r1669Packed 1669 r1669Den 2304 128 8 := @join r1669Packed 1669 r1669Den 2304 64 64 4 4 r1669S2304N64 r1669S2368N64
private theorem r1669S2432N128 : Budget r1669Packed 1669 r1669Den 2432 128 8 := @join r1669Packed 1669 r1669Den 2432 64 64 4 4 r1669S2432N64 r1669S2496N64
private theorem r1669S2560N128 : Budget r1669Packed 1669 r1669Den 2560 128 8 := @join r1669Packed 1669 r1669Den 2560 64 64 4 4 r1669S2560N64 r1669S2624N64
private theorem r1669S2304N256 : Budget r1669Packed 1669 r1669Den 2304 256 16 := @join r1669Packed 1669 r1669Den 2304 128 128 8 8 r1669S2304N128 r1669S2432N128
private theorem r1669S2560N148 : Budget r1669Packed 1669 r1669Den 2560 148 9 := @join r1669Packed 1669 r1669Den 2560 128 20 8 1 r1669S2560N128 r1669S2688N20
private theorem r1669S2304N404 : Budget r1669Packed 1669 r1669Den 2304 404 25 := @join r1669Packed 1669 r1669Den 2304 256 148 16 9 r1669S2304N256 r1669S2560N148
theorem r1669Part3 : Budget r1669Packed 1669 r1669Den 2304 404 25 := r1669S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
